// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';

// class InventoryController extends GetxController {
//   var isLoading = false.obs;
//   var isSubmitting = false.obs;
  
//   var adjustments = [].obs;
//   var products = [].obs;
//   var warehouses = [].obs;

//   // Hapus duplikat /api
//   final String baseUrl = "https://backend-berlianmandiriperkasa.vercel.app/api/api";

//   @override
//   void onInit() {
//     super.onInit();
//     fetchHistory();
//     fetchMasterData();
//   }

//   Future<String?> _getToken() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getString('auth_token');
//   }

//   Future<void> fetchHistory() async {
//     isLoading.value = true;
//     try {
//       final token = await _getToken();
//       final response = await http.get(
//         Uri.parse('$baseUrl/inventory/history'),
//         headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
//       );

//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['success']) adjustments.value = data['data'];
//       }
//     } catch (e) {
//       Get.snackbar('Error', 'Periksa koneksi internet Anda', backgroundColor: Colors.red.shade100, colorText: Colors.red.shade900);
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   Future<void> fetchMasterData() async {
//     try {
//       final token = await _getToken();
//       final response = await http.get(
//         Uri.parse('$baseUrl/inventory/master-data'),
//         headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
//       );

//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['success']) {
//           products.value = data['data']['products'];
//           warehouses.value = data['data']['warehouses'];
//         }
//       }
//     } catch (e) {
//       debugPrint("Gagal mengambil master data: $e");
//     }
//   }

//   Future<void> submitAdjustment({required String warehouseId, required String productSku, required String type, required String quantity, required String reason}) async {
//     isSubmitting.value = true;
//     try {
//       final token = await _getToken();
//       final response = await http.post(
//         Uri.parse('$baseUrl/inventory/adjust'),
//         headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json', 'Content-Type': 'application/json'},
//         body: jsonEncode({
//           'date': DateTime.now().toIso8601String().split('T')[0],
//           'warehouse_id': warehouseId,
//           'product_sku': productSku,
//           'type': type,
//           'quantity': quantity,
//           'reason': reason,
//         }),
//       );

//       final data = jsonDecode(response.body);
//       if (response.statusCode == 200 && data['success']) {
//         Get.back(); 
//         Get.snackbar('Berhasil', data['message'], backgroundColor: Colors.green.shade100, colorText: Colors.green.shade900, icon: const Icon(Icons.check_circle, color: Colors.green));
//         fetchHistory(); 
//       } else {
//         Get.snackbar('Gagal', data['message'] ?? 'Gagal menyesuaikan stok', backgroundColor: Colors.red.shade100, colorText: Colors.red.shade900, icon: const Icon(Icons.error, color: Colors.red));
//       }
//     } catch (e) {
//       Get.snackbar('Error', 'Kesalahan koneksi', backgroundColor: Colors.red.shade100, colorText: Colors.red.shade900);
//     } finally {
//       isSubmitting.value = false;
//     }
//   }

//   // --- TAMBAHAN BARU: FUNGSI TRANSFER ---
//   Future<void> submitTransfer({required String fromWarehouseId, required String toWarehouseId, required String productSku, required String quantity, required String notes}) async {
//     isSubmitting.value = true;
//     try {
//       final token = await _getToken();
//       final response = await http.post(
//         Uri.parse('$baseUrl/inventory/transfer'),
//         headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json', 'Content-Type': 'application/json'},
//         body: jsonEncode({
//           'date': DateTime.now().toIso8601String().split('T')[0],
//           'from_warehouse_id': fromWarehouseId,
//           'to_warehouse_id': toWarehouseId,
//           'product_sku': productSku,
//           'quantity': quantity,
//           'notes': notes,
//         }),
//       );

//       final data = jsonDecode(response.body);
//       if (response.statusCode == 200 && data['success']) {
//         Get.back(); 
//         Get.snackbar('Berhasil', data['message'], backgroundColor: Colors.green.shade100, colorText: Colors.green.shade900, icon: const Icon(Icons.check_circle, color: Colors.green));
//         fetchHistory(); 
//       } else {
//         Get.snackbar('Gagal', data['message'] ?? 'Gagal memproses mutasi', backgroundColor: Colors.red.shade100, colorText: Colors.red.shade900, icon: const Icon(Icons.error, color: Colors.red));
//       }
//     } catch (e) {
//       Get.snackbar('Error', 'Kesalahan koneksi', backgroundColor: Colors.red.shade100, colorText: Colors.red.shade900);
//     } finally {
//       isSubmitting.value = false;
//     }
//   }
// }

// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import '../models/inventory.dart';

// class InventoryController extends GetxController {
//   var isLoading = false.obs;
//   var isSubmitting = false.obs;

//   var adjustments = <StockAdjustment>[].obs;
//   var products = <InventoryProductOption>[].obs;
//   var warehouses = <Warehouse>[].obs;

//   final String baseUrl = "https://backend-berlianmandiriperkasa.vercel.app/api/api";

//   @override
//   void onInit() {
//     super.onInit();
//     fetchHistory();
//     fetchMasterData();
//   }

//   Future<String?> _getToken() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getString('auth_token');
//   }

//   Future<void> fetchHistory() async {
//     isLoading.value = true;
//     try {
//       final token = await _getToken();
//       final response = await http.get(
//         Uri.parse('$baseUrl/inventory/history'),
//         headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
//       );

//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['success'] == true) {
//           final List rawList = data['data'] ?? [];
//           adjustments.value =
//               rawList.map((e) => StockAdjustment.fromJson(e)).toList();
//         }
//       }
//     } catch (e) {
//       Get.snackbar('Error', 'Periksa koneksi internet Anda',
//           backgroundColor: Colors.red.shade100, colorText: Colors.red.shade900);
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   Future<void> fetchMasterData() async {
//     try {
//       final token = await _getToken();
//       final response = await http.get(
//         Uri.parse('$baseUrl/inventory/master-data'),
//         headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
//       );

//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['success'] == true) {
//           final List rawProducts = data['data']['products'] ?? [];
//           final List rawWarehouses = data['data']['warehouses'] ?? [];

//           products.value =
//               rawProducts.map((e) => InventoryProductOption.fromJson(e)).toList();
//           warehouses.value =
//               rawWarehouses.map((e) => Warehouse.fromJson(e)).toList();
//         }
//       }
//     } catch (e) {
//       debugPrint("Gagal mengambil master data: $e");
//     }
//   }

//   Future<void> submitAdjustment({
//     required String warehouseId,
//     required String productSku,
//     required String type,
//     required String quantity,
//     required String reason,
//   }) async {
//     isSubmitting.value = true;
//     try {
//       final token = await _getToken();
//       final response = await http.post(
//         Uri.parse('$baseUrl/inventory/adjust'),
//         headers: {
//           'Authorization': 'Bearer $token',
//           'Accept': 'application/json',
//           'Content-Type': 'application/json',
//         },
//         body: jsonEncode({
//           'date': DateTime.now().toIso8601String().split('T')[0],
//           'warehouse_id': warehouseId,
//           'product_sku': productSku,
//           'type': type,
//           'quantity': quantity,
//           'reason': reason,
//         }),
//       );

//       final data = jsonDecode(response.body);
//       if (response.statusCode == 200 && data['success'] == true) {
//         Get.back();
//         Get.snackbar(
//           'Berhasil',
//           data['message'] ?? 'Penyesuaian stok berhasil.',
//           backgroundColor: Colors.green.shade100,
//           colorText: Colors.green.shade900,
//           icon: const Icon(Icons.check_circle, color: Colors.green),
//         );
//         fetchHistory();
//       } else {
//         Get.snackbar(
//           'Gagal',
//           data['message'] ?? 'Gagal menyesuaikan stok',
//           backgroundColor: Colors.red.shade100,
//           colorText: Colors.red.shade900,
//           icon: const Icon(Icons.error, color: Colors.red),
//         );
//       }
//     } catch (e) {
//       Get.snackbar('Error', 'Kesalahan koneksi',
//           backgroundColor: Colors.red.shade100, colorText: Colors.red.shade900);
//     } finally {
//       isSubmitting.value = false;
//     }
//   }

//   Future<void> submitTransfer({
//     required String fromWarehouseId,
//     required String toWarehouseId,
//     required String productSku,
//     required String quantity,
//     required String notes,
//   }) async {
//     isSubmitting.value = true;
//     try {
//       final token = await _getToken();
//       final response = await http.post(
//         Uri.parse('$baseUrl/inventory/transfer'),
//         headers: {
//           'Authorization': 'Bearer $token',
//           'Accept': 'application/json',
//           'Content-Type': 'application/json',
//         },
//         body: jsonEncode({
//           'date': DateTime.now().toIso8601String().split('T')[0],
//           'from_warehouse_id': fromWarehouseId,
//           'to_warehouse_id': toWarehouseId,
//           'product_sku': productSku,
//           'quantity': quantity,
//           'notes': notes,
//         }),
//       );

//       final data = jsonDecode(response.body);
//       if (response.statusCode == 200 && data['success'] == true) {
//         Get.back();
//         Get.snackbar(
//           'Berhasil',
//           data['message'] ?? 'Mutasi stok berhasil.',
//           backgroundColor: Colors.green.shade100,
//           colorText: Colors.green.shade900,
//           icon: const Icon(Icons.check_circle, color: Colors.green),
//         );
//         fetchHistory();
//       } else {
//         Get.snackbar(
//           'Gagal',
//           data['message'] ?? 'Gagal memproses mutasi',
//           backgroundColor: Colors.red.shade100,
//           colorText: Colors.red.shade900,
//           icon: const Icon(Icons.error, color: Colors.red),
//         );
//       }
//     } catch (e) {
//       Get.snackbar('Error', 'Kesalahan koneksi',
//           backgroundColor: Colors.red.shade100, colorText: Colors.red.shade900);
//     } finally {
//       isSubmitting.value = false;
//     }
//   }
// }

// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import '../models/inventory.dart';

// class InventoryController extends GetxController {
//   var isLoading = false.obs;
//   var isSubmitting = false.obs;

//   var adjustments = <StockAdjustment>[].obs;
//   var products = <InventoryProductOption>[].obs;
//   var warehouses = <Warehouse>[].obs;

//   final String baseUrl = "https://backend-berlianmandiriperkasa.vercel.app/api/api";

//   @override
//   void onInit() {
//     super.onInit();
//     fetchHistory();
//     fetchMasterData();
//   }

//   Future<String?> _getToken() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getString('auth_token');
//   }

//   Future<void> fetchHistory() async {
//     isLoading.value = true;
//     try {
//       final token = await _getToken();
//       final response = await http.get(
//         Uri.parse('$baseUrl/inventory/history'),
//         headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
//       );

//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['success'] == true) {
//           final List rawList = data['data'] ?? [];
//           adjustments.value =
//               rawList.map((e) => StockAdjustment.fromJson(e)).toList();
//         }
//       }
//     } catch (e) {
//       Get.snackbar('Error', 'Periksa koneksi internet Anda',
//           backgroundColor: Colors.red.shade100, colorText: Colors.red.shade900);
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   Future<void> fetchMasterData() async {
//     try {
//       final token = await _getToken();
//       final response = await http.get(
//         Uri.parse('$baseUrl/inventory/master-data'),
//         headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
//       );

//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['success'] == true) {
//           final List rawProducts = data['data']['products'] ?? [];
//           final List rawWarehouses = data['data']['warehouses'] ?? [];

//           products.value =
//               rawProducts.map((e) => InventoryProductOption.fromJson(e)).toList();
//           warehouses.value =
//               rawWarehouses.map((e) => Warehouse.fromJson(e)).toList();
//         }
//       }
//     } catch (e) {
//       debugPrint("Gagal mengambil master data: $e");
//     }
//   }

//   Future<void> submitAdjustment({
//     required String warehouseId,
//     required String productSku,
//     required String type,
//     required String quantity,
//     required String reason,
//   }) async {
//     isSubmitting.value = true;
//     try {
//       final token = await _getToken();
//       final response = await http.post(
//         Uri.parse('$baseUrl/inventory/adjust'),
//         headers: {
//           'Authorization': 'Bearer $token',
//           'Accept': 'application/json',
//           'Content-Type': 'application/json',
//         },
//         body: jsonEncode({
//           'date': DateTime.now().toIso8601String().split('T')[0],
//           'warehouse_id': warehouseId,
//           'product_sku': productSku,
//           'type': type,
//           'quantity': quantity,
//           'reason': reason,
//         }),
//       );

//       final data = jsonDecode(response.body);
//       if (response.statusCode == 200 && data['success'] == true) {
//         Get.back();
//         Get.snackbar(
//           'Berhasil',
//           data['message'] ?? 'Penyesuaian stok berhasil.',
//           backgroundColor: Colors.green.shade100,
//           colorText: Colors.green.shade900,
//           icon: const Icon(Icons.check_circle, color: Colors.green),
//         );
//         fetchHistory();
//       } else {
//         Get.snackbar(
//           'Gagal',
//           data['message'] ?? 'Gagal menyesuaikan stok',
//           backgroundColor: Colors.red.shade100,
//           colorText: Colors.red.shade900,
//           icon: const Icon(Icons.error, color: Colors.red),
//         );
//       }
//     } catch (e) {
//       Get.snackbar('Error', 'Kesalahan koneksi',
//           backgroundColor: Colors.red.shade100, colorText: Colors.red.shade900);
//     } finally {
//       isSubmitting.value = false;
//     }
//   }

//   Future<void> submitTransfer({
//     required String fromWarehouseId,
//     required String toWarehouseId,
//     required String productSku,
//     required String quantity,
//     required String notes,
//   }) async {
//     isSubmitting.value = true;
//     try {
//       final token = await _getToken();
//       final response = await http.post(
//         Uri.parse('$baseUrl/inventory/transfer'),
//         headers: {
//           'Authorization': 'Bearer $token',
//           'Accept': 'application/json',
//           'Content-Type': 'application/json',
//         },
//         body: jsonEncode({
//           'date': DateTime.now().toIso8601String().split('T')[0],
//           'from_warehouse_id': fromWarehouseId,
//           'to_warehouse_id': toWarehouseId,
//           'product_sku': productSku,
//           'quantity': quantity,
//           'notes': notes,
//         }),
//       );

//       final data = jsonDecode(response.body);
//       if (response.statusCode == 200 && data['success'] == true) {
//         Get.back();
//         Get.snackbar(
//           'Berhasil',
//           data['message'] ?? 'Mutasi stok berhasil.',
//           backgroundColor: Colors.green.shade100,
//           colorText: Colors.green.shade900,
//           icon: const Icon(Icons.check_circle, color: Colors.green),
//         );
//         fetchHistory();
//       } else {
//         Get.snackbar(
//           'Gagal',
//           data['message'] ?? 'Gagal memproses mutasi',
//           backgroundColor: Colors.red.shade100,
//           colorText: Colors.red.shade900,
//           icon: const Icon(Icons.error, color: Colors.red),
//         );
//       }
//     } catch (e) {
//       Get.snackbar('Error', 'Kesalahan koneksi',
//           backgroundColor: Colors.red.shade100, colorText: Colors.red.shade900);
//     } finally {
//       isSubmitting.value = false;
//     }
//   }
// }

// import 'dart:async';
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import '../models/inventory.dart';
// import '../services/local_database_service.dart';
// import '../services/sync_service.dart';

// class InventoryController extends GetxController {
//   var isLoading = false.obs;
//   var isSubmitting = false.obs;

//   var adjustments = <StockAdjustment>[].obs;
//   var products = <InventoryProductOption>[].obs;
//   var warehouses = <Warehouse>[].obs;

//   final String baseUrl = "https://backend-berlianmandiriperkasa.vercel.app/api/api";
//   final SyncService syncService = Get.find<SyncService>();
//   final Duration requestTimeout = const Duration(seconds: 8);

//   @override
//   void onInit() {
//     super.onInit();
//     fetchHistory();
//     fetchMasterData();

//     // Otomatis refresh riwayat setiap kali SyncService selesai mengirim data offline
//     ever(syncService.lastSyncedAt, (_) {
//       fetchHistory();
//     });
//   }

//   Future<String?> _getToken() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getString('auth_token');
//   }

//   // ==========================================
//   // READ: RIWAYAT STOK (ONLINE -> FALLBACK OFFLINE)
//   // ==========================================
//   Future<void> fetchHistory() async {
//     isLoading.value = true;
//     try {
//       if (!syncService.isOnline.value) {
//         await _loadHistoryFromCache();
//         return;
//       }

//       final token = await _getToken();
//       final response = await http
//           .get(
//             Uri.parse('$baseUrl/inventory/history'),
//             headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
//           )
//           .timeout(requestTimeout);

//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['success'] == true) {
//           final List rawList = data['data'] ?? [];
//           // Simpan ke SQLite Cache
//           await LocalDatabaseService.instance
//               .saveCache('inventory_history', jsonEncode(rawList));

//           final serverItems =
//               rawList.map((e) => StockAdjustment.fromJson(e)).toList();
//           final pendingItems = await _getPendingLocalAdjustments();
//           adjustments.value = [...pendingItems, ...serverItems];
//         }
//       } else {
//         await _loadHistoryFromCache();
//       }
//     } catch (e) {
//       // Koneksi putus atau timeout -> baca dari SQLite
//       await _loadHistoryFromCache();
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   Future<void> _loadHistoryFromCache() async {
//     final cached = await LocalDatabaseService.instance.getCache('inventory_history');
//     List<StockAdjustment> serverItems = [];
//     if (cached != null) {
//       final List rawList = jsonDecode(cached);
//       serverItems = rawList.map((e) => StockAdjustment.fromJson(e)).toList();
//     }
//     final pendingItems = await _getPendingLocalAdjustments();
//     adjustments.value = [...pendingItems, ...serverItems];
//   }

//   // Ubah antrean offline menjadi item UI sementara agar terlihat di daftar
//   Future<List<StockAdjustment>> _getPendingLocalAdjustments() async {
//     final queue = await LocalDatabaseService.instance.getPendingQueue();
//     final List<StockAdjustment> pendingList = [];

//     for (final item in queue) {
//       if (item['module'] != 'inventory') continue;
//       final body = jsonDecode(item['payload']);
//       final sku = body['product_sku']?.toString() ?? '-';
//       final prodMatch = products.firstWhereOrNull((p) => p.sku == sku);

//       if (item['endpoint'] == '/inventory/adjust') {
//         final whMatch = warehouses
//             .firstWhereOrNull((w) => w.id.toString() == body['warehouse_id']?.toString());
//         pendingList.add(StockAdjustment(
//           date: body['date'] ?? '-',
//           type: body['type'] ?? 'Penambahan',
//           productSku: sku,
//           productName: prodMatch?.name ?? sku,
//           productUnit: '',
//           warehouseName: whMatch?.name ?? 'Gudang #${body['warehouse_id']}',
//           quantity: int.tryParse(body['quantity']?.toString() ?? '0') ?? 0,
//           reason: body['reason'] ?? 'Penyesuaian Offline',
//           isPendingSync: true,
//         ));
//       } else if (item['endpoint'] == '/inventory/transfer') {
//         final fromWh = warehouses.firstWhereOrNull(
//             (w) => w.id.toString() == body['from_warehouse_id']?.toString());
//         final toWh = warehouses.firstWhereOrNull(
//             (w) => w.id.toString() == body['to_warehouse_id']?.toString());
//         pendingList.add(StockAdjustment(
//           date: body['date'] ?? '-',
//           type: 'Pengurangan',
//           productSku: sku,
//           productName: prodMatch?.name ?? sku,
//           productUnit: '',
//           warehouseName: '${fromWh?.name ?? 'Asal'} -> ${toWh?.name ?? 'Tujuan'}',
//           quantity: int.tryParse(body['quantity']?.toString() ?? '0') ?? 0,
//           reason: '[MUTASI OFFLINE] ${body['notes'] ?? ''}',
//           isPendingSync: true,
//         ));
//       }
//     }
//     return pendingList.reversed.toList();
//   }

//   // ==========================================
//   // READ: MASTER DATA (PRODUK & GUDANG)
//   // ==========================================
//   Future<void> fetchMasterData() async {
//     try {
//       if (!syncService.isOnline.value) {
//         await _loadMasterDataFromCache();
//         return;
//       }

//       final token = await _getToken();
//       final response = await http
//           .get(
//             Uri.parse('$baseUrl/inventory/master-data'),
//             headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
//           )
//           .timeout(requestTimeout);

//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['success'] == true) {
//           await LocalDatabaseService.instance
//               .saveCache('inventory_master', jsonEncode(data['data']));
//           _parseMasterData(data['data']);
//         }
//       } else {
//         await _loadMasterDataFromCache();
//       }
//     } catch (e) {
//       await _loadMasterDataFromCache();
//     }
//   }

//   Future<void> _loadMasterDataFromCache() async {
//     final cached = await LocalDatabaseService.instance.getCache('inventory_master');
//     if (cached != null) {
//       _parseMasterData(jsonDecode(cached));
//     }
//   }

//   void _parseMasterData(Map<String, dynamic> payload) {
//     final List rawProducts = payload['products'] ?? [];
//     final List rawWarehouses = payload['warehouses'] ?? [];

//     products.value =
//         rawProducts.map((e) => InventoryProductOption.fromJson(e)).toList();
//     warehouses.value =
//         rawWarehouses.map((e) => Warehouse.fromJson(e)).toList();
//   }

//   // ==========================================
//   // CREATE: STOCK OPNAME (ONLINE -> FALLBACK OFFLINE)
//   // ==========================================
//   Future<void> submitAdjustment({
//     required String warehouseId,
//     required String productSku,
//     required String type,
//     required String quantity,
//     required String reason,
//   }) async {
//     isSubmitting.value = true;
//     final payload = {
//       'date': DateTime.now().toIso8601String().split('T')[0],
//       'warehouse_id': warehouseId,
//       'product_sku': productSku,
//       'type': type,
//       'quantity': quantity,
//       'reason': reason,
//     };

//     try {
//       if (!syncService.isOnline.value) {
//         await _saveOfflineAndNotify('/inventory/adjust', payload);
//         return;
//       }

//       final token = await _getToken();
//       final response = await http
//           .post(
//             Uri.parse('$baseUrl/inventory/adjust'),
//             headers: {
//               'Authorization': 'Bearer $token',
//               'Accept': 'application/json',
//               'Content-Type': 'application/json',
//             },
//             body: jsonEncode(payload),
//           )
//           .timeout(requestTimeout);

//       final data = jsonDecode(response.body);
//       if (response.statusCode == 200 && data['success'] == true) {
//         Get.back();
//         Get.snackbar(
//           'Berhasil',
//           data['message'] ?? 'Penyesuaian stok berhasil.',
//           backgroundColor: Colors.green.shade100,
//           colorText: Colors.green.shade900,
//           icon: const Icon(Icons.check_circle, color: Colors.green),
//         );
//         fetchHistory();
//       } else {
//         Get.snackbar(
//           'Gagal',
//           data['message'] ?? 'Gagal menyesuaikan stok',
//           backgroundColor: Colors.red.shade100,
//           colorText: Colors.red.shade900,
//           icon: const Icon(Icons.error, color: Colors.red),
//         );
//       }
//     } catch (e) {
//       // Timeout / internet putus saat mengirim -> masuk SQLite
//       await _saveOfflineAndNotify('/inventory/adjust', payload);
//     } finally {
//       isSubmitting.value = false;
//     }
//   }

//   // ==========================================
//   // CREATE: MUTASI ANTAR GUDANG (ONLINE -> FALLBACK OFFLINE)
//   // ==========================================
//   Future<void> submitTransfer({
//     required String fromWarehouseId,
//     required String toWarehouseId,
//     required String productSku,
//     required String quantity,
//     required String notes,
//   }) async {
//     isSubmitting.value = true;
//     final payload = {
//       'date': DateTime.now().toIso8601String().split('T')[0],
//       'from_warehouse_id': fromWarehouseId,
//       'to_warehouse_id': toWarehouseId,
//       'product_sku': productSku,
//       'quantity': quantity,
//       'notes': notes,
//     };

//     try {
//       if (!syncService.isOnline.value) {
//         await _saveOfflineAndNotify('/inventory/transfer', payload);
//         return;
//       }

//       final token = await _getToken();
//       final response = await http
//           .post(
//             Uri.parse('$baseUrl/inventory/transfer'),
//             headers: {
//               'Authorization': 'Bearer $token',
//               'Accept': 'application/json',
//               'Content-Type': 'application/json',
//             },
//             body: jsonEncode(payload),
//           )
//           .timeout(requestTimeout);

//       final data = jsonDecode(response.body);
//       if (response.statusCode == 200 && data['success'] == true) {
//         Get.back();
//         Get.snackbar(
//           'Berhasil',
//           data['message'] ?? 'Mutasi stok berhasil.',
//           backgroundColor: Colors.green.shade100,
//           colorText: Colors.green.shade900,
//           icon: const Icon(Icons.check_circle, color: Colors.green),
//         );
//         fetchHistory();
//       } else {
//         Get.snackbar(
//           'Gagal',
//           data['message'] ?? 'Gagal memproses mutasi',
//           backgroundColor: Colors.red.shade100,
//           colorText: Colors.red.shade900,
//           icon: const Icon(Icons.error, color: Colors.red),
//         );
//       }
//     } catch (e) {
//       // Timeout / internet putus saat mengirim -> masuk SQLite
//       await _saveOfflineAndNotify('/inventory/transfer', payload);
//     } finally {
//       isSubmitting.value = false;
//     }
//   }

//   Future<void> _saveOfflineAndNotify(
//       String endpoint, Map<String, dynamic> payload) async {
//     await LocalDatabaseService.instance.addToSyncQueue(
//       method: 'POST',
//       endpoint: endpoint,
//       payload: jsonEncode(payload),
//       module: 'inventory',
//     );
//     await syncService.refreshPendingCount();
//     await _loadHistoryFromCache();

//     Get.back();
//     Get.snackbar(
//       'Tersimpan Offline',
//       'Koneksi tidak stabil. Data disimpan di HP & akan otomatis terkirim saat internet lancar.',
//       backgroundColor: Colors.amber.shade100,
//       colorText: Colors.amber.shade900,
//       icon: const Icon(Icons.cloud_off, color: Colors.amber),
//       duration: const Duration(seconds: 4),
//     );
//   }
// }

// lib/controllers/inventory_controller.dart
import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/inventory.dart';
import '../services/local_database_service.dart';
import '../services/sync_service.dart';

typedef JsonMap = Map<String, dynamic>;

class InventoryController extends GetxController {
  var isLoading = false.obs;
  var isLoadingStockIn = false.obs;
  var isLoadingStockOut = false.obs;
  var isSubmitting = false.obs;

  var adjustments = <StockAdjustment>[].obs;
  var stockIns = <StockAdjustment>[].obs;
  var stockOuts = <StockAdjustment>[].obs;

  var products = <InventoryProductOption>[].obs;
  var warehouses = <Warehouse>[].obs;
  var suppliers = <SupplierOption>[].obs;

  var canApprove = false.obs;
  var searchQuery = ''.obs;

  final String baseUrl =
      "https://backend-berlianmandiriperkasa.vercel.app/api/api";
  final SyncService syncService = Get.find<SyncService>();
  final Duration requestTimeout = const Duration(seconds: 12);

  @override
  void onInit() {
    super.onInit();
    refreshAll();

    ever(syncService.lastSyncedAt, (_) {
      refreshAll(force: true);
    });
  }

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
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

  String _extractErrorMessage(String body, String fallback) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map) {
        if (decoded['message'] != null &&
            decoded['message'].toString().isNotEmpty) {
          return decoded['message'].toString();
        }
        if (decoded['errors'] is Map && (decoded['errors'] as Map).isNotEmpty) {
          final first = (decoded['errors'] as Map).values.first;
          if (first is List && first.isNotEmpty) return first.first.toString();
        }
      }
    } catch (_) {}
    return fallback;
  }

  bool _isSuccessResponse(int statusCode, JsonMap data) {
    return (statusCode == 200 || statusCode == 201) &&
        (data['status'] == 'success' || data['success'] == true);
  }

  Future<void> refreshAll({bool force = false}) async {
    await Future.wait([
      fetchAllData(force: force),
      fetchStockIns(force: force),
      fetchStockOuts(force: force),
    ]);
  }

  // ==========================================
  // 1. READ: ALL ADJUSTMENTS + MASTER DATA
  // ==========================================
  Future<void> fetchAllData({bool force = false}) async {
    isLoading.value = true;
    try {
      if (!syncService.isOnline.value) {
        await _loadAllFromCache();
        return;
      }

      final token = await _getToken();
      final url = '$baseUrl/inventory${force ? '?refresh=1' : ''}';
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      ).timeout(requestTimeout);

      if (response.statusCode == 200) {
        final JsonMap body = jsonDecode(response.body);
        if (_isSuccessResponse(response.statusCode, body)) {
          final JsonMap payload = JsonMap.from(body['data'] ?? {});
          await LocalDatabaseService.instance
              .saveCache('inventory_full_v2', jsonEncode(payload));
          await _applyFullPayload(payload);
          return;
        }
      }
      await _loadAllFromCache();
    } catch (_) {
      await _loadAllFromCache();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _loadAllFromCache() async {
    final cached =
        await LocalDatabaseService.instance.getCache('inventory_full_v2');
    if (cached != null) {
      await _applyFullPayload(JsonMap.from(jsonDecode(cached)));
    } else {
      final pending = await _getPendingLocalAdjustments();
      adjustments.value = pending;
    }
  }

  Future<void> _applyFullPayload(JsonMap payload) async {
    final List rawAdj = payload['adjustments'] ?? [];
    final List rawProducts = payload['products'] ?? [];
    final List rawWarehouses = payload['warehouses'] ?? [];
    final List rawSuppliers = payload['suppliers'] ?? [];

    products.value = rawProducts
        .map((e) => InventoryProductOption.fromJson(JsonMap.from(e)))
        .toList();
    warehouses.value = rawWarehouses
        .map((e) => Warehouse.fromJson(JsonMap.from(e)))
        .toList();
    suppliers.value = rawSuppliers
        .map((e) => SupplierOption.fromJson(JsonMap.from(e)))
        .toList();
    canApprove.value = payload['can_approve'] == true;

    final serverItems = rawAdj
        .map((e) => StockAdjustment.fromJson(JsonMap.from(e)))
        .toList();
    final pendingItems = await _getPendingLocalAdjustments();
    adjustments.value = [...pendingItems, ...serverItems];
  }

  // ==========================================
  // 2. READ: BARANG MASUK & BARANG KELUAR
  // ==========================================
  Future<void> fetchStockIns({bool force = false}) async {
    isLoadingStockIn.value = true;
    try {
      if (!syncService.isOnline.value) {
        await _loadStockInFromCache();
        return;
      }

      final token = await _getToken();
      final url = '$baseUrl/inventory/stock-in${force ? '?refresh=1' : ''}';
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      ).timeout(requestTimeout);

      if (response.statusCode == 200) {
        final JsonMap body = jsonDecode(response.body);
        if (_isSuccessResponse(response.statusCode, body)) {
          final JsonMap payload = JsonMap.from(body['data'] ?? {});
          final List rawList = payload['stockIns'] ?? [];
          await LocalDatabaseService.instance
              .saveCache('inventory_stock_in_v2', jsonEncode(rawList));
          stockIns.value = rawList
              .map((e) => StockAdjustment.fromJson(JsonMap.from(e)))
              .toList();
          return;
        }
      }
      await _loadStockInFromCache();
    } catch (_) {
      await _loadStockInFromCache();
    } finally {
      isLoadingStockIn.value = false;
    }
  }

  Future<void> _loadStockInFromCache() async {
    final cached =
        await LocalDatabaseService.instance.getCache('inventory_stock_in_v2');
    if (cached != null) {
      final List rawList = jsonDecode(cached);
      stockIns.value = rawList
          .map((e) => StockAdjustment.fromJson(JsonMap.from(e)))
          .toList();
    }
  }

  Future<void> fetchStockOuts({bool force = false}) async {
    isLoadingStockOut.value = true;
    try {
      if (!syncService.isOnline.value) {
        await _loadStockOutFromCache();
        return;
      }

      final token = await _getToken();
      final url = '$baseUrl/inventory/stock-out${force ? '?refresh=1' : ''}';
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      ).timeout(requestTimeout);

      if (response.statusCode == 200) {
        final JsonMap body = jsonDecode(response.body);
        if (_isSuccessResponse(response.statusCode, body)) {
          final JsonMap payload = JsonMap.from(body['data'] ?? {});
          final List rawList = payload['stockOuts'] ?? [];
          if (payload.containsKey('can_approve')) {
            canApprove.value = payload['can_approve'] == true;
          }
          await LocalDatabaseService.instance
              .saveCache('inventory_stock_out_v2', jsonEncode(rawList));
          final serverItems = rawList
              .map((e) => StockAdjustment.fromJson(JsonMap.from(e)))
              .toList();
          final pendingOuts = (await _getPendingLocalAdjustments())
              .where((a) => !a.isAdd && !a.isTransfer)
              .toList();
          stockOuts.value = [...pendingOuts, ...serverItems];
          return;
        }
      }
      await _loadStockOutFromCache();
    } catch (_) {
      await _loadStockOutFromCache();
    } finally {
      isLoadingStockOut.value = false;
    }
  }

  Future<void> _loadStockOutFromCache() async {
    final cached =
        await LocalDatabaseService.instance.getCache('inventory_stock_out_v2');
    List<StockAdjustment> serverItems = [];
    if (cached != null) {
      final List rawList = jsonDecode(cached);
      serverItems = rawList
          .map((e) => StockAdjustment.fromJson(JsonMap.from(e)))
          .toList();
    }
    final pendingOuts = (await _getPendingLocalAdjustments())
        .where((a) => !a.isAdd && !a.isTransfer)
        .toList();
    stockOuts.value = [...pendingOuts, ...serverItems];
  }

  // ==========================================
  // 3. CEK STOK & HPP GUDANG REAL-TIME
  // ==========================================
  Future<CurrentStockInfo> fetchCurrentStock({
    required String warehouseId,
    required String productSku,
  }) async {
    if (warehouseId.isEmpty || productSku.isEmpty) {
      return CurrentStockInfo();
    }
    try {
      final token = await _getToken();
      final uri = Uri.parse('$baseUrl/inventory/current-stock').replace(
        queryParameters: {
          'warehouse_id': warehouseId,
          'product_sku': productSku,
        },
      );
      final response = await http.get(
        uri,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      ).timeout(requestTimeout);

      if (response.statusCode == 200) {
        return CurrentStockInfo.fromJson(JsonMap.from(jsonDecode(response.body)));
      }
    } catch (_) {}
    final match = products.firstWhereOrNull((p) => p.sku == productSku);
    return CurrentStockInfo(
      stock: 0,
      unit: match?.unit ?? 'Unit',
      hpp: match?.hpp ?? 0,
    );
  }

  // Filter Pencarian Real-Time 0ms untuk tiap tab
  List<StockAdjustment> filterList(List<StockAdjustment> source) {
    final q = searchQuery.value.trim().toLowerCase();
    if (q.isEmpty) return source;
    return source.where((a) {
      final haystack = [
        a.date,
        a.warehouseName,
        a.productSku,
        a.productName,
        a.type,
        a.purpose,
        a.reason,
        a.status,
      ].join(' ').toLowerCase();
      return haystack.contains(q);
    }).toList();
  }

  // ==========================================
  // 4. CREATE: STOCK OPNAME (PERSIS WEB — MULTIPART FOTO S3)
  // ==========================================
  Future<void> submitOpname({
    required String date,
    required String warehouseId,
    required String productSku,
    required int physicalStock,
    required String reason,
    String? evidencePhotoPath,
  }) async {
    if (!syncService.isOnline.value) {
      Get.snackbar(
        'Offline',
        'Stock Opname dengan unggah foto bukti memerlukan koneksi internet.',
        backgroundColor: Colors.amber.shade100,
        colorText: Colors.amber.shade900,
      );
      return;
    }

    isSubmitting.value = true;
    try {
      final token = await _getToken();
      final req =
          http.MultipartRequest('POST', Uri.parse('$baseUrl/inventory/adjust'));
      req.headers['Authorization'] = 'Bearer $token';
      req.headers['Accept'] = 'application/json';

      req.fields['date'] = date;
      req.fields['warehouse_id'] = warehouseId;
      req.fields['product_sku'] = productSku;
      req.fields['physical_stock'] = physicalStock.toString();
      req.fields['reason'] = reason;

      if (evidencePhotoPath != null && evidencePhotoPath.isNotEmpty) {
        req.files.add(
          await http.MultipartFile.fromPath('evidence_photo', evidencePhotoPath),
        );
      }

      final streamed = await req.send().timeout(const Duration(seconds: 25));
      final response = await http.Response.fromStream(streamed);
      final JsonMap data =
          response.body.isNotEmpty ? JsonMap.from(jsonDecode(response.body)) : {};

      if (_isSuccessResponse(response.statusCode, data)) {
        Get.back();
        Get.snackbar(
          'Berhasil',
          data['message']?.toString() ?? 'Stock Opname berhasil disimpan.',
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
          icon: const Icon(Icons.check_circle, color: Colors.green),
        );
        await refreshAll(force: true);
      } else {
        Get.snackbar(
          'Gagal',
          _extractErrorMessage(response.body, 'Gagal menyimpan Stock Opname.'),
          backgroundColor: Colors.red.shade100,
          colorText: Colors.red.shade900,
          icon: const Icon(Icons.error, color: Colors.red),
        );
      }
    } catch (e) {
      Get.snackbar(
        'Gagal',
        'Terjadi kesalahan saat mengunggah Stock Opname: $e',
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
      );
    } finally {
      isSubmitting.value = false;
    }
  }

  // ==========================================
  // 5. CREATE: BARANG MASUK (PERSIS WEB — DPP/PPN + SURAT JALAN S3)
  // ==========================================
  Future<void> submitStockIn({
    required String date,
    required String contactId,
    required String warehouseId,
    required String productSku,
    required int quantity,
    required double price,
    required String taxMode, // 'include' | 'exclude'
    required String suratJalanPath,
    String notes = '',
  }) async {
    if (!syncService.isOnline.value) {
      Get.snackbar(
        'Offline',
        'Barang Masuk dengan unggah Surat Jalan memerlukan koneksi internet.',
        backgroundColor: Colors.amber.shade100,
        colorText: Colors.amber.shade900,
      );
      return;
    }

    isSubmitting.value = true;
    try {
      final token = await _getToken();
      final req = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl/inventory/stock-in'),
      );
      req.headers['Authorization'] = 'Bearer $token';
      req.headers['Accept'] = 'application/json';

      req.fields['date'] = date;
      req.fields['contact_id'] = contactId;
      req.fields['warehouse_id'] = warehouseId;
      req.fields['product_sku'] = productSku;
      req.fields['quantity'] = quantity.toString();
      req.fields['price'] = price.toString();
      req.fields['tax_mode'] = taxMode;
      if (notes.trim().isNotEmpty) {
        req.fields['notes'] = notes.trim();
      }

      req.files.add(
        await http.MultipartFile.fromPath('surat_jalan', suratJalanPath),
      );

      final streamed = await req.send().timeout(const Duration(seconds: 25));
      final response = await http.Response.fromStream(streamed);
      final JsonMap data =
          response.body.isNotEmpty ? JsonMap.from(jsonDecode(response.body)) : {};

      if (_isSuccessResponse(response.statusCode, data)) {
        Get.back();
        Get.snackbar(
          'Berhasil',
          data['message']?.toString() ?? 'Barang masuk berhasil dicatat.',
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
          icon: const Icon(Icons.check_circle, color: Colors.green),
        );
        await refreshAll(force: true);
      } else {
        Get.snackbar(
          'Gagal',
          _extractErrorMessage(
              response.body, 'Gagal memproses barang masuk.'),
          backgroundColor: Colors.red.shade100,
          colorText: Colors.red.shade900,
          icon: const Icon(Icons.error, color: Colors.red),
        );
      }
    } catch (e) {
      Get.snackbar(
        'Gagal',
        'Terjadi kesalahan saat mengunggah Barang Masuk: $e',
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
      );
    } finally {
      isSubmitting.value = false;
    }
  }

  // ==========================================
  // 6. CREATE: BARANG KELUAR (PERSIS WEB — AUTO-APPROVAL > Rp 1 JT)
  // ==========================================
  Future<void> submitStockOut({
    required String date,
    required String warehouseId,
    required String productSku,
    required int quantity,
    required String purpose, // 'Produksi' | 'Penjualan' | 'Rusak'
    required String reason,
  }) async {
    isSubmitting.value = true;
    final JsonMap payload = {
      'date': date,
      'warehouse_id': int.tryParse(warehouseId) ?? warehouseId,
      'product_sku': productSku,
      'quantity': quantity,
      'purpose': purpose,
      'reason': reason,
    };

    try {
      if (!syncService.isOnline.value) {
        await _saveOfflineAndNotify('/inventory/stock-out', payload);
        return;
      }

      final token = await _getToken();
      final response = await http
          .post(
            Uri.parse('$baseUrl/inventory/stock-out'),
            headers: {
              'Authorization': 'Bearer $token',
              'Accept': 'application/json',
              'Content-Type': 'application/json',
            },
            body: jsonEncode(payload),
          )
          .timeout(requestTimeout);

      final JsonMap data =
          response.body.isNotEmpty ? JsonMap.from(jsonDecode(response.body)) : {};

      if (_isSuccessResponse(response.statusCode, data)) {
        Get.back();
        Get.snackbar(
          'Berhasil',
          data['message']?.toString() ?? 'Barang keluar berhasil dicatat.',
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
          icon: const Icon(Icons.check_circle, color: Colors.green),
        );
        await refreshAll(force: true);
      } else {
        Get.snackbar(
          'Gagal',
          _extractErrorMessage(
              response.body, 'Gagal memproses barang keluar.'),
          backgroundColor: Colors.red.shade100,
          colorText: Colors.red.shade900,
          icon: const Icon(Icons.error, color: Colors.red),
        );
      }
    } catch (_) {
      await _saveOfflineAndNotify('/inventory/stock-out', payload);
    } finally {
      isSubmitting.value = false;
    }
  }

  // ==========================================
  // 7. APPROVE BARANG KELUAR (> Rp 1 JUTA)
  // ==========================================
  Future<void> approveAdjustment(int id) async {
    isSubmitting.value = true;
    try {
      final token = await _getToken();
      final response = await http
          .post(
            Uri.parse('$baseUrl/inventory/$id/approve'),
            headers: {
              'Authorization': 'Bearer $token',
              'Accept': 'application/json',
            },
          )
          .timeout(requestTimeout);

      final JsonMap data =
          response.body.isNotEmpty ? JsonMap.from(jsonDecode(response.body)) : {};

      if (_isSuccessResponse(response.statusCode, data)) {
        Get.snackbar(
          'Disetujui',
          data['message']?.toString() ?? 'Transaksi berhasil disetujui.',
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
          icon: const Icon(Icons.check_circle, color: Colors.green),
        );
        await refreshAll(force: true);
      } else {
        Get.snackbar(
          'Gagal',
          _extractErrorMessage(response.body, 'Gagal menyetujui transaksi.'),
          backgroundColor: Colors.red.shade100,
          colorText: Colors.red.shade900,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Gagal',
        'Koneksi bermasalah saat menyetujui transaksi: $e',
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
      );
    } finally {
      isSubmitting.value = false;
    }
  }

  // ==========================================
  // 8. CREATE: MUTASI ANTAR GUDANG (ONLINE -> FALLBACK OFFLINE)
  // ==========================================
  Future<void> submitTransfer({
    required String date,
    required String fromWarehouseId,
    required String toWarehouseId,
    required String productSku,
    required int quantity,
    required String notes,
  }) async {
    isSubmitting.value = true;
    final JsonMap payload = {
      'date': date,
      'from_warehouse_id': int.tryParse(fromWarehouseId) ?? fromWarehouseId,
      'to_warehouse_id': int.tryParse(toWarehouseId) ?? toWarehouseId,
      'product_sku': productSku,
      'quantity': quantity,
      'notes': notes,
    };

    try {
      if (!syncService.isOnline.value) {
        await _saveOfflineAndNotify('/inventory/transfer', payload);
        return;
      }

      final token = await _getToken();
      final response = await http
          .post(
            Uri.parse('$baseUrl/inventory/transfer'),
            headers: {
              'Authorization': 'Bearer $token',
              'Accept': 'application/json',
              'Content-Type': 'application/json',
            },
            body: jsonEncode(payload),
          )
          .timeout(requestTimeout);

      final JsonMap data =
          response.body.isNotEmpty ? JsonMap.from(jsonDecode(response.body)) : {};

      if (_isSuccessResponse(response.statusCode, data)) {
        Get.back();
        Get.snackbar(
          'Berhasil',
          data['message']?.toString() ?? 'Mutasi stok berhasil.',
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
          icon: const Icon(Icons.check_circle, color: Colors.green),
        );
        await refreshAll(force: true);
      } else {
        Get.snackbar(
          'Gagal',
          _extractErrorMessage(response.body, 'Gagal memproses mutasi.'),
          backgroundColor: Colors.red.shade100,
          colorText: Colors.red.shade900,
          icon: const Icon(Icons.error, color: Colors.red),
        );
      }
    } catch (_) {
      await _saveOfflineAndNotify('/inventory/transfer', payload);
    } finally {
      isSubmitting.value = false;
    }
  }

  // ==========================================
  // OFFLINE QUEUE HELPERS
  // ==========================================
  Future<List<StockAdjustment>> _getPendingLocalAdjustments() async {
    final queue = await LocalDatabaseService.instance.getPendingQueue();
    final List<StockAdjustment> pendingList = [];

    for (final item in queue) {
      if (item['module'] != 'inventory') continue;
      final JsonMap body = JsonMap.from(jsonDecode(item['payload']));
      final sku = body['product_sku']?.toString() ?? '-';
      final prodMatch = products.firstWhereOrNull((p) => p.sku == sku);

      if (item['endpoint'] == '/inventory/transfer') {
        final fromWh = warehouses.firstWhereOrNull(
            (w) => w.id.toString() == body['from_warehouse_id']?.toString());
        final toWh = warehouses.firstWhereOrNull(
            (w) => w.id.toString() == body['to_warehouse_id']?.toString());
        pendingList.add(StockAdjustment(
          date: body['date']?.toString() ?? '-',
          type: 'Pengurangan',
          productSku: sku,
          productName: prodMatch?.name ?? sku,
          productUnit: prodMatch?.unit ?? '',
          warehouseName:
              '${fromWh?.name ?? 'Asal'} -> ${toWh?.name ?? 'Tujuan'}',
          quantity: int.tryParse(body['quantity']?.toString() ?? '0') ?? 0,
          reason: '[MUTASI OFFLINE] ${body['notes'] ?? ''}',
          isPendingSync: true,
        ));
      } else if (item['endpoint'] == '/inventory/stock-out') {
        final whMatch = warehouses.firstWhereOrNull(
            (w) => w.id.toString() == body['warehouse_id']?.toString());
        pendingList.add(StockAdjustment(
          date: body['date']?.toString() ?? '-',
          type: 'Pengurangan',
          productSku: sku,
          productName: prodMatch?.name ?? sku,
          productUnit: prodMatch?.unit ?? '',
          warehouseName: whMatch?.name ?? 'Gudang #${body['warehouse_id']}',
          quantity: int.tryParse(body['quantity']?.toString() ?? '0') ?? 0,
          purpose: body['purpose']?.toString() ?? 'Produksi',
          reason:
              '[KELUAR OFFLINE - ${body['purpose'] ?? ''}] ${body['reason'] ?? ''}',
          isPendingSync: true,
        ));
      }
    }
    return pendingList.reversed.toList();
  }

  Future<void> _saveOfflineAndNotify(String endpoint, JsonMap payload) async {
    await LocalDatabaseService.instance.addToSyncQueue(
      method: 'POST',
      endpoint: endpoint,
      payload: jsonEncode(payload),
      module: 'inventory',
    );
    await syncService.refreshPendingCount();
    await _loadAllFromCache();
    await _loadStockOutFromCache();

    Get.back();
    Get.snackbar(
      'Tersimpan Offline',
      'Koneksi tidak stabil. Data disimpan di HP & akan otomatis terkirim saat internet lancar.',
      backgroundColor: Colors.amber.shade100,
      colorText: Colors.amber.shade900,
      icon: const Icon(Icons.cloud_off, color: Colors.amber),
      duration: const Duration(seconds: 4),
    );
  }
}