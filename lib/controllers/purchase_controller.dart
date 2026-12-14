// lib/controllers/purchase_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

typedef JsonMap = Map<String, dynamic>;
typedef StringMap = Map<String, String>;

class PurchaseController extends GetxController {
  // Ganti sesuai base URL API di proyek bmp_mobile Anda
  static const String apiBaseUrl = 'https://backend-berlianmandiriperkasa.vercel.app/api/api/mobile';

  final GetConnect _client = GetConnect(timeout: const Duration(seconds: 25));

  // Tab 1: Pesanan & Permintaan Penawaran (PO / RFQ)
  final purchases = <JsonMap>[].obs;
  final suppliers = <JsonMap>[].obs;
  final products = <JsonMap>[].obs;
  final nextDocNumber = ''.obs;
  final statusFilter = ''.obs;
  final searchQuery = ''.obs;

  // Tab 2: Penerimaan Barang & Retur
  final pendingOrders = <JsonMap>[].obs; // Status 'Pesanan' (belum masuk gudang)
  final receivedDeliveries = <JsonMap>[].obs; // Status 'Pengiriman' (sudah masuk gudang)
  final warehouses = <JsonMap>[].obs;
  final deliveryFilter = 'pending'.obs; // 'pending' | 'received'

  // Tab 3: Tagihan & Pembayaran Hutang
  final unpaidBills = <JsonMap>[].obs; // readyDeliveries (Pengiriman / Dibayar Sebagian)
  final paidBills = <JsonMap>[].obs; // bills (Tagihan / Lunas)
  final banks = <JsonMap>[].obs;
  final billFilter = 'unpaid'.obs; // 'unpaid' | 'paid'

  // Tab 4: Aging Hutang
  final agingSummary = <String, double>{
    'belum_jatuh_tempo': 0,
    '1_30_hari': 0,
    '31_60_hari': 0,
    '61_90_hari': 0,
    'lebih_90_hari': 0,
  }.obs;
  final agingDetails = <JsonMap>[].obs;
  final totalHutang = 0.0.obs;

  // Loading states
  final isLoadingOrders = false.obs;
  final isLoadingDeliveries = false.obs;
  final isLoadingBills = false.obs;
  final isLoadingAging = false.obs;
  final isSubmitting = false.obs;

  @override
  void onInit() {
    super.onInit();
    refreshAll();
  }

  Future<StringMap> _headers() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token') ?? '';
    return {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      if (token.isNotEmpty) 'Authorization': 'Bearer $token',
    };
  }

  String _extractError(Response res, String fallback) {
    final body = res.body;
    if (body is Map) {
      if (body['message'] != null && body['message'].toString().isNotEmpty) {
        return body['message'].toString();
      }
      if (body['errors'] is Map && (body['errors'] as Map).isNotEmpty) {
        final first = (body['errors'] as Map).values.first;
        if (first is List && first.isNotEmpty) return first.first.toString();
      }
    }
    return fallback;
  }

  List<JsonMap> _toMapList(dynamic raw) {
    if (raw is List) {
      return raw
          .where((e) => e is Map)
          .map((e) => JsonMap.from(e as Map))
          .toList();
    }
    return [];
  }

  double toDouble(dynamic val) {
    if (val == null) return 0;
    if (val is num) return val.toDouble();
    return double.tryParse(val.toString()) ?? 0;
  }

  int toInt(dynamic val) {
    if (val == null) return 0;
    if (val is int) return val;
    if (val is num) return val.toInt();
    return int.tryParse(val.toString()) ?? 0;
  }

  String formatRupiah(num val) {
    final neg = val < 0;
    final digits = val.abs().round().toString();
    final formatted = digits.replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]}.',
    );
    return neg ? '(Rp $formatted)' : 'Rp $formatted';
  }

  Future<void> refreshAll({bool force = false}) async {
    await Future.wait([
      fetchOrders(force: force),
      fetchDeliveries(force: force),
      fetchBills(force: force),
      fetchAging(force: force),
    ]);
  }

  // ==================== TAB 1: ORDERS (PO / RFQ) ====================
  Future<void> fetchOrders({bool force = false}) async {
    isLoadingOrders.value = true;
    try {
      final query = <String, String>{};
      if (statusFilter.value.isNotEmpty) query['status'] = statusFilter.value;
      if (force) query['refresh'] = '1';

      final uri = Uri.parse('$apiBaseUrl/purchases')
          .replace(queryParameters: query.isEmpty ? null : query);
      final res = await _client.get(uri.toString(), headers: await _headers());

      if (res.statusCode == 200 && res.body is Map) {
        final d = res.body['data'] as Map? ?? {};
        purchases.assignAll(_toMapList(d['purchases']));
        suppliers.assignAll(_toMapList(d['suppliers']));
        products.assignAll(_toMapList(d['products']));
        nextDocNumber.value = (d['nextDocNumber'] ?? '').toString();
      }
    } finally {
      isLoadingOrders.value = false;
    }
  }

  List<JsonMap> get filteredPurchases {
    final q = searchQuery.value.trim().toLowerCase();
    if (q.isEmpty) return purchases;
    return purchases.where((p) {
      final ref = (p['reference_no'] ?? '').toString().toLowerCase();
      final sup =
          ((p['contact'] as Map?)?['name'] ?? '').toString().toLowerCase();
      final st = (p['status'] ?? '').toString().toLowerCase();
      return ref.contains(q) || sup.contains(q) || st.contains(q);
    }).toList();
  }

  Future<bool> createPurchase({
    required String date,
    required String dueDate,
    required int contactId,
    required String action, // 'po' | 'quotation'
    required String notes,
    required List<JsonMap> items,
  }) async {
    isSubmitting.value = true;
    try {
      final res = await _client.post(
        '$apiBaseUrl/purchases',
        {
          'date': date,
          'due_date': dueDate,
          'contact_id': contactId,
          'action': action,
          'notes': notes,
          'items': items,
        },
        headers: await _headers(),
      );

      if (res.statusCode == 201 || res.statusCode == 200) {
        Get.back();
        Get.snackbar(
          'success'.tr,
          (res.body?['message'] ?? 'purchase_created_msg'.tr).toString(),
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
        );
        await refreshAll(force: true);
        return true;
      }

      Get.snackbar(
        'error'.tr,
        _extractError(res, 'Gagal menyimpan dokumen pembelian.'),
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
      );
      return false;
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> runOrderAction(int purchaseId, String actionPath) async {
    isSubmitting.value = true;
    try {
      final res = await _client.post(
        '$apiBaseUrl/purchases/$purchaseId/$actionPath',
        {},
        headers: await _headers(),
      );

      if (res.statusCode == 200) {
        Get.snackbar(
          'success'.tr,
          (res.body?['message'] ?? 'Berhasil diperbarui').toString(),
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
        );
        await refreshAll(force: true);
      } else {
        Get.snackbar(
          'error'.tr,
          _extractError(res, 'Aksi gagal diproses.'),
          backgroundColor: Colors.red.shade100,
          colorText: Colors.red.shade900,
        );
      }
    } finally {
      isSubmitting.value = false;
    }
  }

  // ==================== TAB 2: PENERIMAAN & RETUR ====================
  Future<void> fetchDeliveries({bool force = false}) async {
    isLoadingDeliveries.value = true;
    try {
      final url = '$apiBaseUrl/purchases/deliveries${force ? '?refresh=1' : ''}';
      final res = await _client.get(url, headers: await _headers());
      if (res.statusCode == 200 && res.body is Map) {
        final d = res.body['data'] as Map? ?? {};
        pendingOrders.assignAll(_toMapList(d['pendingOrders']));
        receivedDeliveries.assignAll(_toMapList(d['deliveries']));
        warehouses.assignAll(_toMapList(d['warehouses']));
      }
    } finally {
      isLoadingDeliveries.value = false;
    }
  }

  Future<bool> receiveOrder({
    required int purchaseId,
    required int warehouseId,
  }) async {
    isSubmitting.value = true;
    try {
      final res = await _client.post(
        '$apiBaseUrl/purchases/$purchaseId/receive',
        {'warehouse_id': warehouseId},
        headers: await _headers(),
      );

      if (res.statusCode == 200) {
        Get.back();
        Get.snackbar(
          'success'.tr,
          (res.body?['message'] ?? 'Barang berhasil diterima di gudang.')
              .toString(),
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
        );
        await refreshAll(force: true);
        return true;
      }

      Get.snackbar(
        'error'.tr,
        _extractError(res, 'Gagal memproses penerimaan barang.'),
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
      );
      return false;
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<bool> returnPurchase({
    required int purchaseId,
    required int warehouseId,
    required String reason,
  }) async {
    isSubmitting.value = true;
    try {
      final res = await _client.post(
        '$apiBaseUrl/purchases/$purchaseId/return',
        {
          'warehouse_id': warehouseId,
          'reason': reason,
        },
        headers: await _headers(),
      );

      if (res.statusCode == 200) {
        Get.back();
        Get.snackbar(
          'success'.tr,
          (res.body?['message'] ?? 'Retur pembelian berhasil diproses.')
              .toString(),
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
        );
        await refreshAll(force: true);
        return true;
      }

      Get.snackbar(
        'error'.tr,
        _extractError(res, 'Gagal memproses retur pembelian.'),
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
      );
      return false;
    } finally {
      isSubmitting.value = false;
    }
  }

  // ==================== TAB 3: TAGIHAN & PEMBAYARAN HUTANG ====================
  Future<void> fetchBills({bool force = false}) async {
    isLoadingBills.value = true;
    try {
      final url = '$apiBaseUrl/purchases/bills${force ? '?refresh=1' : ''}';
      final res = await _client.get(url, headers: await _headers());
      if (res.statusCode == 200 && res.body is Map) {
        final d = res.body['data'] as Map? ?? {};
        paidBills.assignAll(_toMapList(d['bills']));
        unpaidBills.assignAll(_toMapList(d['readyDeliveries']));
        banks.assignAll(_toMapList(d['banks']));
      }
    } finally {
      isLoadingBills.value = false;
    }
  }

  Future<bool> payBill({
    required int purchaseId,
    required String paymentDate,
    required String paymentAccountCode,
    required double amount,
    required String paymentType,
    String notes = '',
  }) async {
    isSubmitting.value = true;
    try {
      final res = await _client.post(
        '$apiBaseUrl/purchases/$purchaseId/bill',
        {
          'due_date': paymentDate,
          'payment_account': paymentAccountCode,
          'amount': amount,
          'payment_type': paymentType,
          'payment_notes': notes,
        },
        headers: await _headers(),
      );

      if (res.statusCode == 200) {
        Get.back();
        Get.snackbar(
          'success'.tr,
          (res.body?['message'] ?? 'Pembayaran hutang berhasil dicatat.')
              .toString(),
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
        );
        await refreshAll(force: true);
        return true;
      }

      Get.snackbar(
        'error'.tr,
        _extractError(res, 'Gagal memproses pembayaran hutang.'),
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
      );
      return false;
    } finally {
      isSubmitting.value = false;
    }
  }

  // ==================== TAB 4: AGING HUTANG ====================
  Future<void> fetchAging({bool force = false}) async {
    isLoadingAging.value = true;
    try {
      final url = '$apiBaseUrl/purchases/aging${force ? '?refresh=1' : ''}';
      final res = await _client.get(url, headers: await _headers());
      if (res.statusCode == 200 && res.body is Map) {
        final d = res.body['data'] as Map? ?? {};
        final ag = d['agingData'] as Map? ?? {};
        agingSummary.assignAll({
          'belum_jatuh_tempo': toDouble(ag['belum_jatuh_tempo']),
          '1_30_hari': toDouble(ag['1_30_hari']),
          '31_60_hari': toDouble(ag['31_60_hari']),
          '61_90_hari': toDouble(ag['61_90_hari']),
          'lebih_90_hari': toDouble(ag['lebih_90_hari']),
        });
        agingDetails.assignAll(_toMapList(d['details']));
        totalHutang.value = toDouble(d['totalHutang']);
      }
    } finally {
      isLoadingAging.value = false;
    }
  }
}