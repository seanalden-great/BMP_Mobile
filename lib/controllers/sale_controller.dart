// // lib/controllers/sale_controller.dart
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class SaleController extends GetxController {
//   // Ganti sesuai base URL API di proyek bmp_mobile Anda
//   static const String apiBaseUrl = 'https://YOUR_API_DOMAIN/api/mobile';

//   final GetConnect _client = GetConnect(timeout: const Duration(seconds: 25));

//   // Tab 1: Pesanan & Penawaran (SO / QT)
//   final sales = >[].obs;
//   final customers = >[].obs;
//   final products = >[].obs;
//   final nextDocNumber = ''.obs;
//   final statusFilter = ''.obs;
//   final searchQuery = ''.obs;

//   // Tab 2: Invoice & Pembayaran
//   final unpaidInvoices = >[].obs;
//   final paidInvoices = >[].obs;
//   final banks = >[].obs;
//   final invoiceFilter = 'unpaid'.obs; // 'unpaid' | 'paid'

//   // Tab 3: Surat Jalan (Multi-Invoice & Parsial)
//   final deliveries = >[].obs;
//   final eligibleInvoices = >[].obs;
//   final warehouses = >[].obs;

//   // Tab 4: Aging Piutang
//   final agingSummary = <String, double>{
//     'belum_jatuh_tempo': 0,
//     '1_30_hari': 0,
//     '31_60_hari': 0,
//     '61_90_hari': 0,
//     'lebih_90_hari': 0,
//   }.obs;
//   final agingDetails = >[].obs;
//   final totalPiutang = 0.0.obs;

//   // Loading states
//   final isLoadingOrders = false.obs;
//   final isLoadingInvoices = false.obs;
//   final isLoadingDeliveries = false.obs;
//   final isLoadingAging = false.obs;
//   final isSubmitting = false.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     refreshAll();
//   }

//   Future> _headers() async {
//     final prefs = await SharedPreferences.getInstance();
//     final token = prefs.getString('auth_token') ?? '';
//     return {
//       'Accept': 'application/json',
//       'Content-Type': 'application/json',
//       if (token.isNotEmpty) 'Authorization': 'Bearer $token',
//     };
//   }

//   String _extractError(Response res, String fallback) {
//     final body = res.body;
//     if (body is Map) {
//       if (body['message'] != null && body['message'].toString().isNotEmpty) {
//         return body['message'].toString();
//       }
//       if (body['errors'] is Map && (body['errors'] as Map).isNotEmpty) {
//         final first = (body['errors'] as Map).values.first;
//         if (first is List && first.isNotEmpty) return first.first.toString();
//       }
//     }
//     return fallback;
//   }

//   List> _toMapList(dynamic raw) {
//     if (raw is List) {
//       return raw
//           .whereType()
//           .map((e) => Map<String, dynamic>.from(e))
//           .toList();
//     }
//     return [];
//   }

//   double toDouble(dynamic val) {
//     if (val == null) return 0;
//     if (val is num) return val.toDouble();
//     return double.tryParse(val.toString()) ?? 0;
//   }

//   int toInt(dynamic val) {
//     if (val == null) return 0;
//     if (val is int) return val;
//     if (val is num) return val.toInt();
//     return int.tryParse(val.toString()) ?? 0;
//   }

//   String formatRupiah(num val) {
//     final neg = val < 0;
//     final digits = val.abs().round().toString();
//     final formatted = digits.replaceAllMapped(
//       RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
//       (m) => '${m[1]}.',
//     );
//     return neg ? '(Rp $formatted)' : 'Rp $formatted';
//   }

//   Future<void> refreshAll({bool force = false}) async {
//     await Future.wait([
//       fetchOrders(force: force),
//       fetchInvoices(force: force),
//       fetchDeliveries(force: force),
//       fetchAging(force: force),
//     ]);
//   }

//   // ==================== TAB 1: ORDERS ====================
//   Future<void> fetchOrders({bool force = false}) async {
//     isLoadingOrders.value = true;
//     try {
//       final query = <String, String>{};
//       if (statusFilter.value.isNotEmpty) query['status'] = statusFilter.value;
//       if (force) query['refresh'] = '1';

//       final uri = Uri.parse('$apiBaseUrl/sales')
//           .replace(queryParameters: query.isEmpty ? null : query);
//       final res = await _client.get(uri.toString(), headers: await _headers());

//       if (res.statusCode == 200 && res.body is Map) {
//         final d = res.body['data'] as Map? ?? {};
//         sales.assignAll(_toMapList(d['sales']));
//         customers.assignAll(_toMapList(d['customers']));
//         products.assignAll(_toMapList(d['products']));
//         nextDocNumber.value = (d['nextDocNumber'] ?? '').toString();
//       }
//     } finally {
//       isLoadingOrders.value = false;
//     }
//   }

//   List> get filteredSales {
//     final q = searchQuery.value.trim().toLowerCase();
//     if (q.isEmpty) return sales;
//     return sales.where((s) {
//       final ref = (s['reference_no'] ?? '').toString().toLowerCase();
//       final cust = ((s['contact'] as Map?)?['name'] ?? '').toString().toLowerCase();
//       final st = (s['status'] ?? '').toString().toLowerCase();
//       return ref.contains(q) || cust.contains(q) || st.contains(q);
//     }).toList();
//   }

//   Future<bool> createSale({
//     required String date,
//     required String dueDate,
//     required int contactId,
//     required String action, // 'so' | 'quotation'
//     required String notes,
//     required List> items,
//   }) async {
//     isSubmitting.value = true;
//     try {
//       final res = await _client.post(
//         '$apiBaseUrl/sales',
//         {
//           'date': date,
//           'due_date': dueDate,
//           'contact_id': contactId,
//           'action': action,
//           'notes': notes,
//           'items': items,
//         },
//         headers: await _headers(),
//       );

//       if (res.statusCode == 201 || res.statusCode == 200) {
//         Get.back();
//         Get.snackbar(
//           'success'.tr,
//           (res.body?['message'] ?? 'sale_created_msg'.tr).toString(),
//           backgroundColor: Colors.green.shade100,
//           colorText: Colors.green.shade900,
//         );
//         await refreshAll(force: true);
//         return true;
//       }

//       Get.snackbar(
//         'error'.tr,
//         _extractError(res, 'Gagal menyimpan dokumen penjualan.'),
//         backgroundColor: Colors.red.shade100,
//         colorText: Colors.red.shade900,
//       );
//       return false;
//     } finally {
//       isSubmitting.value = false;
//     }
//   }

//   Future<void> runOrderAction(int saleId, String actionPath) async {
//     isSubmitting.value = true;
//     try {
//       final res = await _client.post(
//         '$apiBaseUrl/sales/$saleId/$actionPath',
//         {},
//         headers: await _headers(),
//       );
//       if (res.statusCode == 200) {
//         Get.snackbar(
//           'success'.tr,
//           (res.body?['message'] ?? 'Berhasil diperbarui').toString(),
//           backgroundColor: Colors.green.shade100,
//           colorText: Colors.green.shade900,
//         );
//         await refreshAll(force: true);
//       } else {
//         Get.snackbar(
//           'error'.tr,
//           _extractError(res, 'Aksi gagal diproses.'),
//           backgroundColor: Colors.red.shade100,
//           colorText: Colors.red.shade900,
//         );
//       }
//     } finally {
//       isSubmitting.value = false;
//     }
//   }

//   // ==================== TAB 2: INVOICES ====================
//   Future<void> fetchInvoices({bool force = false}) async {
//     isLoadingInvoices.value = true;
//     try {
//       final url = '$apiBaseUrl/sales/invoices${force ? '?refresh=1' : ''}';
//       final res = await _client.get(url, headers: await _headers());
//       if (res.statusCode == 200 && res.body is Map) {
//         final d = res.body['data'] as Map? ?? {};
//         paidInvoices.assignAll(_toMapList(d['invoices']));
//         unpaidInvoices.assignAll(_toMapList(d['readyDeliveries']));
//         banks.assignAll(_toMapList(d['banks']));
//       }
//     } finally {
//       isLoadingInvoices.value = false;
//     }
//   }

//   Future<bool> recordPayment({
//     required int saleId,
//     required String paymentDate,
//     required String paymentAccountCode,
//     required double amount,
//     required String paymentType,
//     String notes = '',
//   }) async {
//     isSubmitting.value = true;
//     try {
//       final res = await _client.post(
//         '$apiBaseUrl/sales/$saleId/invoice',
//         {
//           'due_date': paymentDate,
//           'payment_account': paymentAccountCode,
//           'amount': amount,
//           'payment_type': paymentType,
//           'payment_notes': notes,
//         },
//         headers: await _headers(),
//       );

//       if (res.statusCode == 200) {
//         Get.back();
//         Get.snackbar(
//           'success'.tr,
//           (res.body?['message'] ?? 'Pembayaran berhasil dicatat').toString(),
//           backgroundColor: Colors.green.shade100,
//           colorText: Colors.green.shade900,
//         );
//         await refreshAll(force: true);
//         return true;
//       }

//       Get.snackbar(
//         'error'.tr,
//         _extractError(res, 'Gagal mencatat pembayaran.'),
//         backgroundColor: Colors.red.shade100,
//         colorText: Colors.red.shade900,
//       );
//       return false;
//     } finally {
//       isSubmitting.value = false;
//     }
//   }

//   // ==================== TAB 3: DELIVERIES (SURAT JALAN) ====================
//   Future<void> fetchDeliveries({bool force = false}) async {
//     isLoadingDeliveries.value = true;
//     try {
//       final url = '$apiBaseUrl/sales/deliveries${force ? '?refresh=1' : ''}';
//       final res = await _client.get(url, headers: await _headers());
//       if (res.statusCode == 200 && res.body is Map) {
//         final d = res.body['data'] as Map? ?? {};
//         deliveries.assignAll(_toMapList(d['deliveries']));
//         eligibleInvoices.assignAll(_toMapList(d['eligibleInvoices']));
//         warehouses.assignAll(_toMapList(d['warehouses']));
//       }
//     } finally {
//       isLoadingDeliveries.value = false;
//     }
//   }

//   Future<bool> createDelivery({
//     required int contactId,
//     required String deliveryDate,
//     required String driverInfo,
//     required String notes,
//     required List> items,
//   }) async {
//     isSubmitting.value = true;
//     try {
//       final res = await _client.post(
//         '$apiBaseUrl/sales/deliveries',
//         {
//           'contact_id': contactId,
//           'delivery_date': deliveryDate,
//           'driver_info': driverInfo,
//           'notes': notes,
//           'items': items,
//         },
//         headers: await _headers(),
//       );

//       if (res.statusCode == 201 || res.statusCode == 200) {
//         Get.back();
//         Get.snackbar(
//           'success'.tr,
//           (res.body?['message'] ?? 'Surat Jalan berhasil dibuat').toString(),
//           backgroundColor: Colors.green.shade100,
//           colorText: Colors.green.shade900,
//         );
//         await refreshAll(force: true);
//         return true;
//       }

//       Get.snackbar(
//         'error'.tr,
//         _extractError(res, 'Gagal membuat Surat Jalan.'),
//         backgroundColor: Colors.red.shade100,
//         colorText: Colors.red.shade900,
//       );
//       return false;
//     } finally {
//       isSubmitting.value = false;
//     }
//   }

//   Future<bool> returnDelivery({
//     required int deliveryId,
//     required int warehouseId,
//     required String reason,
//   }) async {
//     isSubmitting.value = true;
//     try {
//       final res = await _client.post(
//         '$apiBaseUrl/sales/deliveries/$deliveryId/return',
//         {
//           'warehouse_id': warehouseId,
//           'reason': reason,
//         },
//         headers: await _headers(),
//       );

//       if (res.statusCode == 200) {
//         Get.back();
//         Get.snackbar(
//           'success'.tr,
//           (res.body?['message'] ?? 'Retur Surat Jalan berhasil').toString(),
//           backgroundColor: Colors.green.shade100,
//           colorText: Colors.green.shade900,
//         );
//         await refreshAll(force: true);
//         return true;
//       }

//       Get.snackbar(
//         'error'.tr,
//         _extractError(res, 'Gagal memproses retur Surat Jalan.'),
//         backgroundColor: Colors.red.shade100,
//         colorText: Colors.red.shade900,
//       );
//       return false;
//     } finally {
//       isSubmitting.value = false;
//     }
//   }

//   // ==================== TAB 4: AGING PIUTANG ====================
//   Future<void> fetchAging({bool force = false}) async {
//     isLoadingAging.value = true;
//     try {
//       final url = '$apiBaseUrl/sales/aging${force ? '?refresh=1' : ''}';
//       final res = await _client.get(url, headers: await _headers());
//       if (res.statusCode == 200 && res.body is Map) {
//         final d = res.body['data'] as Map? ?? {};
//         final ag = d['agingData'] as Map? ?? {};
//         agingSummary.assignAll({
//           'belum_jatuh_tempo': toDouble(ag['belum_jatuh_tempo']),
//           '1_30_hari': toDouble(ag['1_30_hari']),
//           '31_60_hari': toDouble(ag['31_60_hari']),
//           '61_90_hari': toDouble(ag['61_90_hari']),
//           'lebih_90_hari': toDouble(ag['lebih_90_hari']),
//         });
//         agingDetails.assignAll(_toMapList(d['details']));
//         totalPiutang.value = toDouble(d['totalPiutang']);
//       }
//     } finally {
//       isLoadingAging.value = false;
//     }
//   }
// }

// lib/controllers/sale_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

typedef JsonMap = Map<String, dynamic>;
typedef StringMap = Map<String, String>;

class SaleController extends GetxController {
  // Ganti sesuai base URL API di proyek bmp_mobile Anda
  static const String apiBaseUrl = 'https://backend-berlianmandiriperkasa.vercel.app/api/api/mobile';

  final GetConnect _client = GetConnect(timeout: const Duration(seconds: 25));

  // Tab 1: Pesanan & Penawaran (SO / QT)
  final sales = <JsonMap>[].obs;
  final customers = <JsonMap>[].obs;
  final products = <JsonMap>[].obs;
  final nextDocNumber = ''.obs;
  final statusFilter = ''.obs;
  final searchQuery = ''.obs;

  // Tab 2: Invoice & Pembayaran
  final unpaidInvoices = <JsonMap>[].obs;
  final paidInvoices = <JsonMap>[].obs;
  final banks = <JsonMap>[].obs;
  final invoiceFilter = 'unpaid'.obs; // 'unpaid' | 'paid'

  // Tab 3: Surat Jalan (Multi-Invoice & Parsial)
  final deliveries = <JsonMap>[].obs;
  final eligibleInvoices = <JsonMap>[].obs;
  final warehouses = <JsonMap>[].obs;

  // Tab 4: Aging Piutang
  final agingSummary = <String, double>{
    'belum_jatuh_tempo': 0,
    '1_30_hari': 0,
    '31_60_hari': 0,
    '61_90_hari': 0,
    'lebih_90_hari': 0,
  }.obs;
  final agingDetails = <JsonMap>[].obs;
  final totalPiutang = 0.0.obs;

  // Loading states
  final isLoadingOrders = false.obs;
  final isLoadingInvoices = false.obs;
  final isLoadingDeliveries = false.obs;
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
      fetchInvoices(force: force),
      fetchDeliveries(force: force),
      fetchAging(force: force),
    ]);
  }

  // ==================== TAB 1: ORDERS ====================
  Future<void> fetchOrders({bool force = false}) async {
    isLoadingOrders.value = true;
    try {
      final query = <String, String>{};
      if (statusFilter.value.isNotEmpty) query['status'] = statusFilter.value;
      if (force) query['refresh'] = '1';

      final uri = Uri.parse('$apiBaseUrl/sales')
          .replace(queryParameters: query.isEmpty ? null : query);
      final res = await _client.get(uri.toString(), headers: await _headers());

      if (res.statusCode == 200 && res.body is Map) {
        final d = res.body['data'] as Map? ?? {};
        sales.assignAll(_toMapList(d['sales']));
        customers.assignAll(_toMapList(d['customers']));
        products.assignAll(_toMapList(d['products']));
        nextDocNumber.value = (d['nextDocNumber'] ?? '').toString();
      }
    } finally {
      isLoadingOrders.value = false;
    }
  }

  List<JsonMap> get filteredSales {
    final q = searchQuery.value.trim().toLowerCase();
    if (q.isEmpty) return sales;
    return sales.where((s) {
      final ref = (s['reference_no'] ?? '').toString().toLowerCase();
      final cust =
          ((s['contact'] as Map?)?['name'] ?? '').toString().toLowerCase();
      final st = (s['status'] ?? '').toString().toLowerCase();
      return ref.contains(q) || cust.contains(q) || st.contains(q);
    }).toList();
  }

  Future<bool> createSale({
    required String date,
    required String dueDate,
    required int contactId,
    required String action, // 'so' | 'quotation'
    required String notes,
    required List<JsonMap> items,
  }) async {
    isSubmitting.value = true;
    try {
      final res = await _client.post(
        '$apiBaseUrl/sales',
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
          (res.body?['message'] ?? 'sale_created_msg'.tr).toString(),
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
        );
        await refreshAll(force: true);
        return true;
      }

      Get.snackbar(
        'error'.tr,
        _extractError(res, 'Gagal menyimpan dokumen penjualan.'),
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
      );
      return false;
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> runOrderAction(int saleId, String actionPath) async {
    isSubmitting.value = true;
    try {
      final res = await _client.post(
        '$apiBaseUrl/sales/$saleId/$actionPath',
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

  // ==================== TAB 2: INVOICES ====================
  Future<void> fetchInvoices({bool force = false}) async {
    isLoadingInvoices.value = true;
    try {
      final url = '$apiBaseUrl/sales/invoices${force ? '?refresh=1' : ''}';
      final res = await _client.get(url, headers: await _headers());
      if (res.statusCode == 200 && res.body is Map) {
        final d = res.body['data'] as Map? ?? {};
        paidInvoices.assignAll(_toMapList(d['invoices']));
        unpaidInvoices.assignAll(_toMapList(d['readyDeliveries']));
        banks.assignAll(_toMapList(d['banks']));
      }
    } finally {
      isLoadingInvoices.value = false;
    }
  }

  Future<bool> recordPayment({
    required int saleId,
    required String paymentDate,
    required String paymentAccountCode,
    required double amount,
    required String paymentType,
    String notes = '',
  }) async {
    isSubmitting.value = true;
    try {
      final res = await _client.post(
        '$apiBaseUrl/sales/$saleId/invoice',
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
          (res.body?['message'] ?? 'Pembayaran berhasil dicatat').toString(),
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
        );
        await refreshAll(force: true);
        return true;
      }

      Get.snackbar(
        'error'.tr,
        _extractError(res, 'Gagal mencatat pembayaran.'),
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
      );
      return false;
    } finally {
      isSubmitting.value = false;
    }
  }

  // ==================== TAB 3: DELIVERIES (SURAT JALAN) ====================
  Future<void> fetchDeliveries({bool force = false}) async {
    isLoadingDeliveries.value = true;
    try {
      final url = '$apiBaseUrl/sales/deliveries${force ? '?refresh=1' : ''}';
      final res = await _client.get(url, headers: await _headers());
      if (res.statusCode == 200 && res.body is Map) {
        final d = res.body['data'] as Map? ?? {};
        deliveries.assignAll(_toMapList(d['deliveries']));
        eligibleInvoices.assignAll(_toMapList(d['eligibleInvoices']));
        warehouses.assignAll(_toMapList(d['warehouses']));
      }
    } finally {
      isLoadingDeliveries.value = false;
    }
  }

  Future<bool> createDelivery({
    required int contactId,
    required String deliveryDate,
    required String driverInfo,
    required String notes,
    required List<JsonMap> items,
  }) async {
    isSubmitting.value = true;
    try {
      final res = await _client.post(
        '$apiBaseUrl/sales/deliveries',
        {
          'contact_id': contactId,
          'delivery_date': deliveryDate,
          'driver_info': driverInfo,
          'notes': notes,
          'items': items,
        },
        headers: await _headers(),
      );

      if (res.statusCode == 201 || res.statusCode == 200) {
        Get.back();
        Get.snackbar(
          'success'.tr,
          (res.body?['message'] ?? 'Surat Jalan berhasil dibuat').toString(),
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
        );
        await refreshAll(force: true);
        return true;
      }

      Get.snackbar(
        'error'.tr,
        _extractError(res, 'Gagal membuat Surat Jalan.'),
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
      );
      return false;
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<bool> returnDelivery({
    required int deliveryId,
    required int warehouseId,
    required String reason,
  }) async {
    isSubmitting.value = true;
    try {
      final res = await _client.post(
        '$apiBaseUrl/sales/deliveries/$deliveryId/return',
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
          (res.body?['message'] ?? 'Retur Surat Jalan berhasil').toString(),
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
        );
        await refreshAll(force: true);
        return true;
      }

      Get.snackbar(
        'error'.tr,
        _extractError(res, 'Gagal memproses retur Surat Jalan.'),
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
      );
      return false;
    } finally {
      isSubmitting.value = false;
    }
  }

  // ==================== TAB 4: AGING PIUTANG ====================
  Future<void> fetchAging({bool force = false}) async {
    isLoadingAging.value = true;
    try {
      final url = '$apiBaseUrl/sales/aging${force ? '?refresh=1' : ''}';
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
        totalPiutang.value = toDouble(d['totalPiutang']);
      }
    } finally {
      isLoadingAging.value = false;
    }
  }
}