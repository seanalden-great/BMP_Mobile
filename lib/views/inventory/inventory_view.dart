// import 'package:bmp_mobile/routes/app_pages.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../../controllers/inventory_controller.dart';

// void logout() async {
//     // Hapus sesi lokal
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.remove('auth_token');

//     // Jangan lupa panggil API Logout ke server (Opsional tapi disarankan)
//     // ...

//     // Lempar kembali ke halaman Login secara permanen (hapus histori navigasi)
//     Get.offAllNamed(Routes.LOGIN);
//   }

// class InventoryView extends StatelessWidget {
//   const InventoryView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(InventoryController());

//     return Scaffold(
//       backgroundColor: const Color(0xFFF8FAFC),
//       appBar: AppBar(
//         title: const Text('Data Pergerakan Stok & Gudang', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
//         backgroundColor: const Color(0xFF2563EB),
//         foregroundColor: const Color(0xFF1E293B),
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout, color: Colors.white),
//             tooltip: 'Keluar',
//             onPressed: () {
//               Get.defaultDialog(
//                 title: "Konfirmasi Keluar",
//                 middleText: "Anda yakin ingin keluar dari sistem?",
//                 textCancel: "Batal",
//                 textConfirm: "Ya, Keluar",
//                 confirmTextColor: Colors.white,
//                 buttonColor: Colors.red,
//                 onConfirm: () => logout(),
//               );
//             },
//           )
//         ],
//       ),
//       body: Obx(() {
//         if (controller.isLoading.value && controller.adjustments.isEmpty) {
//           return const Center(child: CircularProgressIndicator(color: Color(0xFF2563EB)));
//         }

//         if (controller.adjustments.isEmpty) {
//           return Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(Icons.archive_outlined, size: 64, color: Colors.grey.shade400),
//                 const SizedBox(height: 16),
//                 Text('Belum ada riwayat stok & mutasi.', style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.w500)),
//               ],
//             ),
//           );
//         }

//         return RefreshIndicator(
//           onRefresh: controller.fetchHistory,
//           color: const Color(0xFF2563EB),
//           child: ListView.builder(
//             padding: const EdgeInsets.only(top: 8, left: 16, right: 16, bottom: 80),
//             itemCount: controller.adjustments.length,
//             itemBuilder: (context, index) {
//               final adj = controller.adjustments[index];
//               final isAdd = adj['type'] == 'Penambahan';
//               final isTransfer = adj['reason'].toString().contains('[MUTASI');

//               return Card(
//                 elevation: 0,
//                 color: Colors.white,
//                 shape: RoundedRectangleBorder(
//                   side: BorderSide(color: Colors.grey.shade200),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 margin: const EdgeInsets.only(bottom: 12),
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Container(
//                             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                             decoration: BoxDecoration(
//                               color: isTransfer ? Colors.blue.shade50 : (isAdd ? Colors.green.shade50 : Colors.red.shade50),
//                               borderRadius: BorderRadius.circular(6),
//                             ),
//                             child: Row(
//                               children: [
//                                 Icon(
//                                   isTransfer ? Icons.repeat : (isAdd ? Icons.arrow_upward : Icons.arrow_downward),
//                                   size: 14,
//                                   color: isTransfer ? Colors.blue.shade700 : (isAdd ? Colors.green.shade700 : Colors.red.shade700),
//                                 ),
//                                 const SizedBox(width: 4),
//                                 Text(
//                                   isTransfer ? 'MUTASI STOK' : (isAdd ? 'TAMBAH' : 'KURANG'),
//                                   style: TextStyle(
//                                     fontSize: 10,
//                                     fontWeight: FontWeight.bold,
//                                     color: isTransfer ? Colors.blue.shade700 : (isAdd ? Colors.green.shade700 : Colors.red.shade700),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           Text(adj['date'] ?? '-', style: TextStyle(fontSize: 12, color: Colors.grey.shade500, fontWeight: FontWeight.w600)),
//                         ],
//                       ),
//                       const SizedBox(height: 12),
//                       Text(
//                         '[${adj['product_sku']}] ${adj['product'] != null ? adj['product']['name'] : 'Produk Dihapus'}',
//                         style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF1E293B)),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         'Lokasi: ${adj['warehouse'] != null ? adj['warehouse']['name'] : 'Gudang Utama'}',
//                         style: TextStyle(fontSize: 13, color: Colors.grey.shade600, fontWeight: FontWeight.w500),
//                       ),
//                       const Divider(height: 24),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Expanded(
//                             child: Text(
//                               '"${adj['reason']}"',
//                               style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: Colors.grey),
//                               maxLines: 2,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                           ),
//                           Text(
//                             '${adj['quantity']} ${adj['product'] != null ? adj['product']['unit'] : ''}',
//                             style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Color(0xFF0F172A)),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         );
//       }),

//       // Mengubah FAB untuk memunculkan Pilihan Aksi
//       floatingActionButton: FloatingActionButton(
//         onPressed: () => _showActionPicker(context, controller),
//         backgroundColor: const Color(0xFF2563EB),
//         foregroundColor: Colors.white,
//         child: const Icon(Icons.add),
//       ),
//     );
//   }

//   // --- LACI MENU (ACTION PICKER) ---
//   void _showActionPicker(BuildContext context, InventoryController controller) {
//     Get.bottomSheet(
//       Container(
//         padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
//         decoration: const BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             const Text('Pilih Tindakan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
//             const SizedBox(height: 16),
//             ListTile(
//               leading: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.teal.shade50, borderRadius: BorderRadius.circular(8)), child: Icon(Icons.inventory, color: Colors.teal.shade600)),
//               title: const Text('Stock Opname (Penyesuaian Fisik)', style: TextStyle(fontWeight: FontWeight.bold)),
//               subtitle: const Text('Cocokkan stok sistem dengan stok riil di gudang.'),
//               onTap: () {
//                 Get.back();
//                 _showAdjustmentForm(context, controller);
//               },
//             ),
//             const Divider(),
//             ListTile(
//               leading: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(8)), child: Icon(Icons.repeat, color: Colors.blue.shade600)),
//               title: const Text('Mutasi Antar Gudang', style: TextStyle(fontWeight: FontWeight.bold)),
//               subtitle: const Text('Pindahkan barang dari satu cabang ke cabang lain.'),
//               onTap: () {
//                 Get.back();
//                 _showTransferForm(context, controller);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // --- FORM STOCK OPNAME (SEBELUMNYA) ---
//   void _showAdjustmentForm(BuildContext context, InventoryController controller) {
//     String? selectedWarehouseId, selectedProductSku, selectedType = 'Penambahan';
//     final qtyController = TextEditingController();
//     final reasonController = TextEditingController();

//     Get.bottomSheet(
//       isScrollControlled: true,
//       backgroundColor: Colors.white,
//       shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
//       Padding(
//         padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 20, right: 20, top: 20),
//         child: SingleChildScrollView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               const Text('Form Penyesuaian Stok', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
//               const SizedBox(height: 16),
//               DropdownButtonFormField<String>(
//                 decoration: InputDecoration(labelText: 'Lokasi Gudang', border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)), contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12)),
//                 items: controller.warehouses.map((wh) => DropdownMenuItem<String>(value: wh['id'].toString(), child: Text('[${wh['code']}] ${wh['name']}', style: const TextStyle(fontSize: 14)))).toList(),
//                 onChanged: (val) => selectedWarehouseId = val,
//               ),
//               const SizedBox(height: 12),
//               DropdownButtonFormField<String>(
//                 decoration: InputDecoration(labelText: 'Pilih Produk', border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)), contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12)),
//                 isExpanded: true,
//                 items: controller.products.map((p) => DropdownMenuItem<String>(value: p['sku'].toString(), child: Text('[${p['sku']}] ${p['name']}', style: const TextStyle(fontSize: 14)))).toList(),
//                 onChanged: (val) => selectedProductSku = val,
//               ),
//               const SizedBox(height: 12),
//               Row(
//                 children: [
//                   Expanded(
//                     flex: 3,
//                     child: DropdownButtonFormField<String>(
//                       value: selectedType,
//                       decoration: InputDecoration(labelText: 'Tipe Mutasi', border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)), contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12)),
//                       items: const [
//                         DropdownMenuItem(value: 'Penambahan', child: Text('(+) Tambah', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold))),
//                         DropdownMenuItem(value: 'Pengurangan', child: Text('(-) Kurang', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold))),
//                       ],
//                       onChanged: (val) => selectedType = val,
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     flex: 2,
//                     child: TextField(controller: qtyController, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: 'Kuantitas', border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)), contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12))),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 12),
//               TextField(controller: reasonController, maxLines: 2, decoration: InputDecoration(labelText: 'Alasan Penyesuaian', border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)))),
//               const SizedBox(height: 24),
//               Obx(() => ElevatedButton(
//                 onPressed: controller.isSubmitting.value ? null : () {
//                   if (selectedWarehouseId == null || selectedProductSku == null || qtyController.text.isEmpty) {
//                     Get.snackbar('Validasi Gagal', 'Mohon lengkapi Gudang, Produk, dan Kuantitas', backgroundColor: Colors.amber.shade100, colorText: Colors.amber.shade900);
//                     return;
//                   }
//                   controller.submitAdjustment(warehouseId: selectedWarehouseId!, productSku: selectedProductSku!, type: selectedType!, quantity: qtyController.text.trim(), reason: reasonController.text.trim().isEmpty ? 'Penyesuaian Fisik Lapangan' : reasonController.text.trim());
//                 },
//                 style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0D9488), foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
//                 child: controller.isSubmitting.value ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) : const Text('Simpan & Jurnal', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//               )),
//               const SizedBox(height: 24),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // --- FORM BARU: MUTASI ANTAR GUDANG (TRANSFER) ---
//   void _showTransferForm(BuildContext context, InventoryController controller) {
//     String? fromWarehouseId, toWarehouseId, selectedProductSku;
//     final qtyController = TextEditingController();
//     final notesController = TextEditingController();

//     Get.bottomSheet(
//       isScrollControlled: true,
//       backgroundColor: Colors.white,
//       shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
//       Padding(
//         padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 20, right: 20, top: 20),
//         child: SingleChildScrollView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               Row(
//                 children: [
//                   Icon(Icons.repeat, color: Colors.blue.shade600),
//                   const SizedBox(width: 8),
//                   const Text('Transfer Antar Gudang', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
//                 ],
//               ),
//               const SizedBox(height: 16),
//               DropdownButtonFormField<String>(
//                 decoration: InputDecoration(labelText: 'Gudang Asal (Keluar)', border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)), contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12), fillColor: Colors.red.shade50, filled: true),
//                 items: controller.warehouses.map((wh) => DropdownMenuItem<String>(value: wh['id'].toString(), child: Text('[${wh['code']}] ${wh['name']}', style: const TextStyle(fontSize: 14)))).toList(),
//                 onChanged: (val) => fromWarehouseId = val,
//               ),
//               const SizedBox(height: 12),
//               DropdownButtonFormField<String>(
//                 decoration: InputDecoration(labelText: 'Gudang Tujuan (Masuk)', border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)), contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12), fillColor: Colors.green.shade50, filled: true),
//                 items: controller.warehouses.map((wh) => DropdownMenuItem<String>(value: wh['id'].toString(), child: Text('[${wh['code']}] ${wh['name']}', style: const TextStyle(fontSize: 14)))).toList(),
//                 onChanged: (val) => toWarehouseId = val,
//               ),
//               const SizedBox(height: 12),
//               Row(
//                 children: [
//                   Expanded(
//                     flex: 2,
//                     child: DropdownButtonFormField<String>(
//                       decoration: InputDecoration(labelText: 'Pilih Produk', border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)), contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12)),
//                       isExpanded: true,
//                       items: controller.products.map((p) => DropdownMenuItem<String>(value: p['sku'].toString(), child: Text('[${p['sku']}] ${p['name']}', style: const TextStyle(fontSize: 14)))).toList(),
//                       onChanged: (val) => selectedProductSku = val,
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     flex: 1,
//                     child: TextField(controller: qtyController, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: 'Jumlah', border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)), contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12))),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 12),
//               TextField(controller: notesController, maxLines: 2, decoration: InputDecoration(labelText: 'Catatan Pengiriman (Nopol, Supir, dsb)', border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)))),
//               const SizedBox(height: 24),
//               Obx(() => ElevatedButton(
//                 onPressed: controller.isSubmitting.value ? null : () {
//                   if (fromWarehouseId == null || toWarehouseId == null || selectedProductSku == null || qtyController.text.isEmpty) {
//                     Get.snackbar('Validasi Gagal', 'Lengkapi seluruh data wajib!', backgroundColor: Colors.amber.shade100, colorText: Colors.amber.shade900);
//                     return;
//                   }
//                   if (fromWarehouseId == toWarehouseId) {
//                     Get.snackbar('Kesalahan', 'Gudang Asal dan Tujuan tidak boleh sama.', backgroundColor: Colors.red.shade100, colorText: Colors.red.shade900);
//                     return;
//                   }
//                   controller.submitTransfer(fromWarehouseId: fromWarehouseId!, toWarehouseId: toWarehouseId!, productSku: selectedProductSku!, quantity: qtyController.text.trim(), notes: notesController.text.trim());
//                 },
//                 style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2563EB), foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
//                 child: controller.isSubmitting.value ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) : const Text('Proses Pindahkan Stok', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//               )),
//               const SizedBox(height: 24),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:bmp_mobile/routes/app_pages.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../../controllers/inventory_controller.dart';

// void logout() async {
//   final prefs = await SharedPreferences.getInstance();
//   await prefs.remove('auth_token');
//   Get.offAllNamed(Routes.LOGIN);
// }

// class InventoryView extends StatelessWidget {
//   const InventoryView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(InventoryController());

//     return Scaffold(
//       backgroundColor: const Color(0xFFF8FAFC),
//       appBar: AppBar(
//         title: const Text('Data Pergerakan Stok & Gudang',
//             style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
//         backgroundColor: const Color(0xFF2563EB),
//         foregroundColor: const Color(0xFF1E293B),
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout, color: Colors.white),
//             tooltip: 'Keluar',
//             onPressed: () {
//               Get.defaultDialog(
//                 title: "Konfirmasi Keluar",
//                 middleText: "Anda yakin ingin keluar dari sistem?",
//                 textCancel: "Batal",
//                 textConfirm: "Ya, Keluar",
//                 confirmTextColor: Colors.white,
//                 buttonColor: Colors.red,
//                 onConfirm: () => logout(),
//               );
//             },
//           )
//         ],
//       ),
//       body: Obx(() {
//         if (controller.isLoading.value && controller.adjustments.isEmpty) {
//           return const Center(
//               child: CircularProgressIndicator(color: Color(0xFF2563EB)));
//         }

//         if (controller.adjustments.isEmpty) {
//           return Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(Icons.archive_outlined, size: 64, color: Colors.grey.shade400),
//                 const SizedBox(height: 16),
//                 Text('Belum ada riwayat stok & mutasi.',
//                     style: TextStyle(
//                         color: Colors.grey.shade600, fontWeight: FontWeight.w500)),
//               ],
//             ),
//           );
//         }

//         return RefreshIndicator(
//           onRefresh: controller.fetchHistory,
//           color: const Color(0xFF2563EB),
//           child: ListView.builder(
//             padding: const EdgeInsets.only(top: 8, left: 16, right: 16, bottom: 80),
//             itemCount: controller.adjustments.length,
//             itemBuilder: (context, index) {
//               final adj = controller.adjustments[index];

//               return Card(
//                 elevation: 0,
//                 color: Colors.white,
//                 shape: RoundedRectangleBorder(
//                   side: BorderSide(color: Colors.grey.shade200),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 margin: const EdgeInsets.only(bottom: 12),
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Container(
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 8, vertical: 4),
//                             decoration: BoxDecoration(
//                               color: adj.isTransfer
//                                   ? Colors.blue.shade50
//                                   : (adj.isAdd
//                                       ? Colors.green.shade50
//                                       : Colors.red.shade50),
//                               borderRadius: BorderRadius.circular(6),
//                             ),
//                             child: Row(
//                               children: [
//                                 Icon(
//                                   adj.isTransfer
//                                       ? Icons.repeat
//                                       : (adj.isAdd
//                                           ? Icons.arrow_upward
//                                           : Icons.arrow_downward),
//                                   size: 14,
//                                   color: adj.isTransfer
//                                       ? Colors.blue.shade700
//                                       : (adj.isAdd
//                                           ? Colors.green.shade700
//                                           : Colors.red.shade700),
//                                 ),
//                                 const SizedBox(width: 4),
//                                 Text(
//                                   adj.isTransfer
//                                       ? 'MUTASI STOK'
//                                       : (adj.isAdd ? 'TAMBAH' : 'KURANG'),
//                                   style: TextStyle(
//                                     fontSize: 10,
//                                     fontWeight: FontWeight.bold,
//                                     color: adj.isTransfer
//                                         ? Colors.blue.shade700
//                                         : (adj.isAdd
//                                             ? Colors.green.shade700
//                                             : Colors.red.shade700),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           Text(adj.date,
//                               style: TextStyle(
//                                   fontSize: 12,
//                                   color: Colors.grey.shade500,
//                                   fontWeight: FontWeight.w600)),
//                         ],
//                       ),
//                       const SizedBox(height: 12),
//                       Text(
//                         '[${adj.productSku}] ${adj.productName}',
//                         style: const TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 15,
//                             color: Color(0xFF1E293B)),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         'Lokasi: ${adj.warehouseName}',
//                         style: TextStyle(
//                             fontSize: 13,
//                             color: Colors.grey.shade600,
//                             fontWeight: FontWeight.w500),
//                       ),
//                       const Divider(height: 24),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Expanded(
//                             child: Text(
//                               '"${adj.reason}"',
//                               style: const TextStyle(
//                                   fontSize: 12,
//                                   fontStyle: FontStyle.italic,
//                                   color: Colors.grey),
//                               maxLines: 2,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                           ),
//                           Text(
//                             '${adj.quantity} ${adj.productUnit}',
//                             style: const TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.w900,
//                                 color: Color(0xFF0F172A)),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         );
//       }),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () => _showActionPicker(context, controller),
//         backgroundColor: const Color(0xFF2563EB),
//         foregroundColor: Colors.white,
//         child: const Icon(Icons.add),
//       ),
//     );
//   }

//   // --- LACI MENU (ACTION PICKER) ---
//   void _showActionPicker(BuildContext context, InventoryController controller) {
//     Get.bottomSheet(
//       Container(
//         padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
//         decoration: const BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             const Text('Pilih Tindakan',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 textAlign: TextAlign.center),
//             const SizedBox(height: 16),
//             ListTile(
//               leading: Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                       color: Colors.teal.shade50,
//                       borderRadius: BorderRadius.circular(8)),
//                   child: Icon(Icons.inventory, color: Colors.teal.shade600)),
//               title: const Text('Stock Opname (Penyesuaian Fisik)',
//                   style: TextStyle(fontWeight: FontWeight.bold)),
//               subtitle: const Text('Cocokkan stok sistem dengan stok riil di gudang.'),
//               onTap: () {
//                 Get.back();
//                 _showAdjustmentForm(context, controller);
//               },
//             ),
//             const Divider(),
//             ListTile(
//               leading: Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                       color: Colors.blue.shade50,
//                       borderRadius: BorderRadius.circular(8)),
//                   child: Icon(Icons.repeat, color: Colors.blue.shade600)),
//               title: const Text('Mutasi Antar Gudang',
//                   style: TextStyle(fontWeight: FontWeight.bold)),
//               subtitle: const Text('Pindahkan barang dari satu cabang ke cabang lain.'),
//               onTap: () {
//                 Get.back();
//                 _showTransferForm(context, controller);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // --- FORM STOCK OPNAME ---
//   void _showAdjustmentForm(BuildContext context, InventoryController controller) {
//     String? selectedWarehouseId, selectedProductSku, selectedType = 'Penambahan';
//     final qtyController = TextEditingController();
//     final reasonController = TextEditingController();

//     Get.bottomSheet(
//       isScrollControlled: true,
//       backgroundColor: Colors.white,
//       shape: const RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
//       Padding(
//         padding: EdgeInsets.only(
//             bottom: MediaQuery.of(context).viewInsets.bottom,
//             left: 20,
//             right: 20,
//             top: 20),
//         child: SingleChildScrollView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               const Text('Form Penyesuaian Stok',
//                   style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Color(0xFF1E293B))),
//               const SizedBox(height: 16),
//               DropdownButtonFormField<String>(
//                 decoration: InputDecoration(
//                     labelText: 'Lokasi Gudang',
//                     border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                     contentPadding:
//                         const EdgeInsets.symmetric(horizontal: 16, vertical: 12)),
//                 items: controller.warehouses
//                     .map((wh) => DropdownMenuItem<String>(
//                         value: wh.id.toString(),
//                         child: Text('[${wh.code}] ${wh.name}',
//                             style: const TextStyle(fontSize: 14))))
//                     .toList(),
//                 onChanged: (val) => selectedWarehouseId = val,
//               ),
//               const SizedBox(height: 12),
//               DropdownButtonFormField<String>(
//                 decoration: InputDecoration(
//                     labelText: 'Pilih Produk',
//                     border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                     contentPadding:
//                         const EdgeInsets.symmetric(horizontal: 16, vertical: 12)),
//                 isExpanded: true,
//                 items: controller.products
//                     .map((p) => DropdownMenuItem<String>(
//                         value: p.sku,
//                         child: Text('[${p.sku}] ${p.name}',
//                             style: const TextStyle(fontSize: 14))))
//                     .toList(),
//                 onChanged: (val) => selectedProductSku = val,
//               ),
//               const SizedBox(height: 12),
//               Row(
//                 children: [
//                   Expanded(
//                     flex: 3,
//                     child: DropdownButtonFormField<String>(
//                       value: selectedType,
//                       decoration: InputDecoration(
//                           labelText: 'Tipe Mutasi',
//                           border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10)),
//                           contentPadding: const EdgeInsets.symmetric(
//                               horizontal: 16, vertical: 12)),
//                       items: const [
//                         DropdownMenuItem(
//                             value: 'Penambahan',
//                             child: Text('(+) Tambah',
//                                 style: TextStyle(
//                                     color: Colors.green,
//                                     fontWeight: FontWeight.bold))),
//                         DropdownMenuItem(
//                             value: 'Pengurangan',
//                             child: Text('(-) Kurang',
//                                 style: TextStyle(
//                                     color: Colors.red,
//                                     fontWeight: FontWeight.bold))),
//                       ],
//                       onChanged: (val) => selectedType = val,
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     flex: 2,
//                     child: TextField(
//                         controller: qtyController,
//                         keyboardType: TextInputType.number,
//                         decoration: InputDecoration(
//                             labelText: 'Kuantitas',
//                             border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(10)),
//                             contentPadding: const EdgeInsets.symmetric(
//                                 horizontal: 16, vertical: 12))),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 12),
//               TextField(
//                   controller: reasonController,
//                   maxLines: 2,
//                   decoration: InputDecoration(
//                       labelText: 'Alasan Penyesuaian',
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10)))),
//               const SizedBox(height: 24),
//               Obx(() => ElevatedButton(
//                     onPressed: controller.isSubmitting.value
//                         ? null
//                         : () {
//                             if (selectedWarehouseId == null ||
//                                 selectedProductSku == null ||
//                                 qtyController.text.isEmpty) {
//                               Get.snackbar('Validasi Gagal',
//                                   'Mohon lengkapi Gudang, Produk, dan Kuantitas',
//                                   backgroundColor: Colors.amber.shade100,
//                                   colorText: Colors.amber.shade900);
//                               return;
//                             }
//                             controller.submitAdjustment(
//                                 warehouseId: selectedWarehouseId!,
//                                 productSku: selectedProductSku!,
//                                 type: selectedType!,
//                                 quantity: qtyController.text.trim(),
//                                 reason: reasonController.text.trim().isEmpty
//                                     ? 'Penyesuaian Fisik Lapangan'
//                                     : reasonController.text.trim());
//                           },
//                     style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF0D9488),
//                         foregroundColor: Colors.white,
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10))),
//                     child: controller.isSubmitting.value
//                         ? const SizedBox(
//                             height: 20,
//                             width: 20,
//                             child: CircularProgressIndicator(
//                                 color: Colors.white, strokeWidth: 2))
//                         : const Text('Simpan & Jurnal',
//                             style: TextStyle(
//                                 fontSize: 16, fontWeight: FontWeight.bold)),
//                   )),
//               const SizedBox(height: 24),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // --- FORM MUTASI ANTAR GUDANG (TRANSFER) ---
//   void _showTransferForm(BuildContext context, InventoryController controller) {
//     String? fromWarehouseId, toWarehouseId, selectedProductSku;
//     final qtyController = TextEditingController();
//     final notesController = TextEditingController();

//     Get.bottomSheet(
//       isScrollControlled: true,
//       backgroundColor: Colors.white,
//       shape: const RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
//       Padding(
//         padding: EdgeInsets.only(
//             bottom: MediaQuery.of(context).viewInsets.bottom,
//             left: 20,
//             right: 20,
//             top: 20),
//         child: SingleChildScrollView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               Row(
//                 children: [
//                   Icon(Icons.repeat, color: Colors.blue.shade600),
//                   const SizedBox(width: 8),
//                   const Text('Transfer Antar Gudang',
//                       style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: Color(0xFF1E293B))),
//                 ],
//               ),
//               const SizedBox(height: 16),
//               DropdownButtonFormField<String>(
//                 decoration: InputDecoration(
//                     labelText: 'Gudang Asal (Keluar)',
//                     border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                     contentPadding:
//                         const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//                     fillColor: Colors.red.shade50,
//                     filled: true),
//                 items: controller.warehouses
//                     .map((wh) => DropdownMenuItem<String>(
//                         value: wh.id.toString(),
//                         child: Text('[${wh.code}] ${wh.name}',
//                             style: const TextStyle(fontSize: 14))))
//                     .toList(),
//                 onChanged: (val) => fromWarehouseId = val,
//               ),
//               const SizedBox(height: 12),
//               DropdownButtonFormField<String>(
//                 decoration: InputDecoration(
//                     labelText: 'Gudang Tujuan (Masuk)',
//                     border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                     contentPadding:
//                         const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//                     fillColor: Colors.green.shade50,
//                     filled: true),
//                 items: controller.warehouses
//                     .map((wh) => DropdownMenuItem<String>(
//                         value: wh.id.toString(),
//                         child: Text('[${wh.code}] ${wh.name}',
//                             style: const TextStyle(fontSize: 14))))
//                     .toList(),
//                 onChanged: (val) => toWarehouseId = val,
//               ),
//               const SizedBox(height: 12),
//               Row(
//                 children: [
//                   Expanded(
//                     flex: 2,
//                     child: DropdownButtonFormField<String>(
//                       decoration: InputDecoration(
//                           labelText: 'Pilih Produk',
//                           border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10)),
//                           contentPadding: const EdgeInsets.symmetric(
//                               horizontal: 16, vertical: 12)),
//                       isExpanded: true,
//                       items: controller.products
//                           .map((p) => DropdownMenuItem<String>(
//                               value: p.sku,
//                               child: Text('[${p.sku}] ${p.name}',
//                                   style: const TextStyle(fontSize: 14))))
//                           .toList(),
//                       onChanged: (val) => selectedProductSku = val,
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     flex: 1,
//                     child: TextField(
//                         controller: qtyController,
//                         keyboardType: TextInputType.number,
//                         decoration: InputDecoration(
//                             labelText: 'Jumlah',
//                             border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(10)),
//                             contentPadding: const EdgeInsets.symmetric(
//                                 horizontal: 16, vertical: 12))),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 12),
//               TextField(
//                   controller: notesController,
//                   maxLines: 2,
//                   decoration: InputDecoration(
//                       labelText: 'Catatan Pengiriman (Nopol, Supir, dsb)',
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10)))),
//               const SizedBox(height: 24),
//               Obx(() => ElevatedButton(
//                     onPressed: controller.isSubmitting.value
//                         ? null
//                         : () {
//                             if (fromWarehouseId == null ||
//                                 toWarehouseId == null ||
//                                 selectedProductSku == null ||
//                                 qtyController.text.isEmpty) {
//                               Get.snackbar(
//                                   'Validasi Gagal', 'Lengkapi seluruh data wajib!',
//                                   backgroundColor: Colors.amber.shade100,
//                                   colorText: Colors.amber.shade900);
//                               return;
//                             }
//                             if (fromWarehouseId == toWarehouseId) {
//                               Get.snackbar('Kesalahan',
//                                   'Gudang Asal dan Tujuan tidak boleh sama.',
//                                   backgroundColor: Colors.red.shade100,
//                                   colorText: Colors.red.shade900);
//                               return;
//                             }
//                             controller.submitTransfer(
//                                 fromWarehouseId: fromWarehouseId!,
//                                 toWarehouseId: toWarehouseId!,
//                                 productSku: selectedProductSku!,
//                                 quantity: qtyController.text.trim(),
//                                 notes: notesController.text.trim());
//                           },
//                     style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF2563EB),
//                         foregroundColor: Colors.white,
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10))),
//                     child: controller.isSubmitting.value
//                         ? const SizedBox(
//                             height: 20,
//                             width: 20,
//                             child: CircularProgressIndicator(
//                                 color: Colors.white, strokeWidth: 2))
//                         : const Text('Proses Pindahkan Stok',
//                             style: TextStyle(
//                                 fontSize: 16, fontWeight: FontWeight.bold)),
//                   )),
//               const SizedBox(height: 24),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:bmp_mobile/routes/app_pages.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../../controllers/inventory_controller.dart';

// void logout() async {
//   final prefs = await SharedPreferences.getInstance();
//   await prefs.remove('auth_token');
//   Get.offAllNamed(Routes.LOGIN);
// }

// class InventoryView extends StatelessWidget {
//   const InventoryView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(InventoryController());

//     return Scaffold(
//       backgroundColor: const Color(0xFFF8FAFC),
//       appBar: AppBar(
//         title: const Text('Data Pergerakan Stok & Gudang',
//             style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
//         backgroundColor: const Color(0xFF2563EB),
//         foregroundColor: const Color(0xFF1E293B),
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout, color: Colors.white),
//             tooltip: 'Keluar',
//             onPressed: () {
//               Get.defaultDialog(
//                 title: "Konfirmasi Keluar",
//                 middleText: "Anda yakin ingin keluar dari sistem?",
//                 textCancel: "Batal",
//                 textConfirm: "Ya, Keluar",
//                 confirmTextColor: Colors.white,
//                 buttonColor: Colors.red,
//                 onConfirm: () => logout(),
//               );
//             },
//           )
//         ],
//       ),
//       body: Column(
//         children: [
//           // Banner Status Offline / Antrean Sinkronisasi
//           Obx(() {
//             final sync = controller.syncService;
//             if (sync.isOnline.value && sync.pendingCount.value == 0) {
//               return const SizedBox.shrink();
//             }

//             final bool online = sync.isOnline.value;
//             return Container(
//               width: double.infinity,
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//               color: online ? Colors.amber.shade100 : Colors.red.shade100,
//               child: Row(
//                 children: [
//                   Icon(
//                     online ? Icons.cloud_upload : Icons.wifi_off,
//                     size: 18,
//                     color: online ? Colors.amber.shade900 : Colors.red.shade900,
//                   ),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: Text(
//                       !online
//                           ? 'Mode Offline (${sync.pendingCount.value} antrean tersimpan di HP)'
//                           : '${sync.pendingCount.value} data offline menunggu sinkronisasi',
//                       style: TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.bold,
//                         color: online
//                             ? Colors.amber.shade900
//                             : Colors.red.shade900,
//                       ),
//                     ),
//                   ),
//                   if (online && !sync.isSyncing.value)
//                     TextButton(
//                       onPressed: sync.syncPendingQueue,
//                       style: TextButton.styleFrom(
//                         padding: const EdgeInsets.symmetric(horizontal: 8),
//                         minimumSize: const Size(50, 28),
//                       ),
//                       child: const Text('Sync',
//                           style: TextStyle(fontWeight: FontWeight.bold)),
//                     ),
//                   if (sync.isSyncing.value)
//                     const SizedBox(
//                       width: 16,
//                       height: 16,
//                       child: CircularProgressIndicator(strokeWidth: 2),
//                     ),
//                 ],
//               ),
//             );
//           }),

//           // Daftar Riwayat Pergerakan Stok
//           Expanded(
//             child: Obx(() {
//               if (controller.isLoading.value &&
//                   controller.adjustments.isEmpty) {
//                 return const Center(
//                     child: CircularProgressIndicator(color: Color(0xFF2563EB)));
//               }

//               if (controller.adjustments.isEmpty) {
//                 return Center(
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(Icons.archive_outlined,
//                           size: 64, color: Colors.grey.shade400),
//                       const SizedBox(height: 16),
//                       Text('Belum ada riwayat stok & mutasi.',
//                           style: TextStyle(
//                               color: Colors.grey.shade600,
//                               fontWeight: FontWeight.w500)),
//                     ],
//                   ),
//                 );
//               }

//               return RefreshIndicator(
//                 onRefresh: controller.fetchHistory,
//                 color: const Color(0xFF2563EB),
//                 child: ListView.builder(
//                   padding: const EdgeInsets.only(
//                       top: 8, left: 16, right: 16, bottom: 80),
//                   itemCount: controller.adjustments.length,
//                   itemBuilder: (context, index) {
//                     final adj = controller.adjustments[index];

//                     return Card(
//                       elevation: 0,
//                       color: Colors.white,
//                       shape: RoundedRectangleBorder(
//                         side: BorderSide(
//                           color: adj.isPendingSync
//                               ? Colors.amber.shade400
//                               : Colors.grey.shade200,
//                         ),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       margin: const EdgeInsets.only(bottom: 12),
//                       child: Padding(
//                         padding: const EdgeInsets.all(16.0),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Container(
//                                   padding: const EdgeInsets.symmetric(
//                                       horizontal: 8, vertical: 4),
//                                   decoration: BoxDecoration(
//                                     color: adj.isTransfer
//                                         ? Colors.blue.shade50
//                                         : (adj.isAdd
//                                             ? Colors.green.shade50
//                                             : Colors.red.shade50),
//                                     borderRadius: BorderRadius.circular(6),
//                                   ),
//                                   child: Row(
//                                     children: [
//                                       Icon(
//                                         adj.isTransfer
//                                             ? Icons.repeat
//                                             : (adj.isAdd
//                                                 ? Icons.arrow_upward
//                                                 : Icons.arrow_downward),
//                                         size: 14,
//                                         color: adj.isTransfer
//                                             ? Colors.blue.shade700
//                                             : (adj.isAdd
//                                                 ? Colors.green.shade700
//                                                 : Colors.red.shade700),
//                                       ),
//                                       const SizedBox(width: 4),
//                                       Text(
//                                         adj.isTransfer
//                                             ? 'MUTASI STOK'
//                                             : (adj.isAdd ? 'TAMBAH' : 'KURANG'),
//                                         style: TextStyle(
//                                           fontSize: 10,
//                                           fontWeight: FontWeight.bold,
//                                           color: adj.isTransfer
//                                               ? Colors.blue.shade700
//                                               : (adj.isAdd
//                                                   ? Colors.green.shade700
//                                                   : Colors.red.shade700),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 Row(
//                                   children: [
//                                     if (adj.isPendingSync) ...[
//                                       Container(
//                                         padding: const EdgeInsets.symmetric(
//                                             horizontal: 6, vertical: 2),
//                                         decoration: BoxDecoration(
//                                           color: Colors.amber.shade100,
//                                           borderRadius:
//                                               BorderRadius.circular(4),
//                                         ),
//                                         child: Text(
//                                           'Menunggu Sync',
//                                           style: TextStyle(
//                                             fontSize: 9,
//                                             fontWeight: FontWeight.bold,
//                                             color: Colors.amber.shade900,
//                                           ),
//                                         ),
//                                       ),
//                                       const SizedBox(width: 8),
//                                     ],
//                                     Text(adj.date,
//                                         style: TextStyle(
//                                             fontSize: 12,
//                                             color: Colors.grey.shade500,
//                                             fontWeight: FontWeight.w600)),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(height: 12),
//                             Text(
//                               '[${adj.productSku}] ${adj.productName}',
//                               style: const TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 15,
//                                   color: Color(0xFF1E293B)),
//                             ),
//                             const SizedBox(height: 4),
//                             Text(
//                               'Lokasi: ${adj.warehouseName}',
//                               style: TextStyle(
//                                   fontSize: 13,
//                                   color: Colors.grey.shade600,
//                                   fontWeight: FontWeight.w500),
//                             ),
//                             const Divider(height: 24),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Expanded(
//                                   child: Text(
//                                     '"${adj.reason}"',
//                                     style: const TextStyle(
//                                         fontSize: 12,
//                                         fontStyle: FontStyle.italic,
//                                         color: Colors.grey),
//                                     maxLines: 2,
//                                     overflow: TextOverflow.ellipsis,
//                                   ),
//                                 ),
//                                 Text(
//                                   '${adj.quantity} ${adj.productUnit}',
//                                   style: const TextStyle(
//                                       fontSize: 18,
//                                       fontWeight: FontWeight.w900,
//                                       color: Color(0xFF0F172A)),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               );
//             }),
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () => _showActionPicker(context, controller),
//         backgroundColor: const Color(0xFF2563EB),
//         foregroundColor: Colors.white,
//         child: const Icon(Icons.add),
//       ),
//     );
//   }

//   // --- LACI MENU (ACTION PICKER) ---
//   void _showActionPicker(BuildContext context, InventoryController controller) {
//     Get.bottomSheet(
//       Container(
//         padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
//         decoration: const BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             const Text('Pilih Tindakan',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 textAlign: TextAlign.center),
//             const SizedBox(height: 16),
//             ListTile(
//               leading: Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                       color: Colors.teal.shade50,
//                       borderRadius: BorderRadius.circular(8)),
//                   child: Icon(Icons.inventory, color: Colors.teal.shade600)),
//               title: const Text('Stock Opname (Penyesuaian Fisik)',
//                   style: TextStyle(fontWeight: FontWeight.bold)),
//               subtitle:
//                   const Text('Cocokkan stok sistem dengan stok riil di gudang.'),
//               onTap: () {
//                 Get.back();
//                 _showAdjustmentForm(context, controller);
//               },
//             ),
//             const Divider(),
//             ListTile(
//               leading: Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                       color: Colors.blue.shade50,
//                       borderRadius: BorderRadius.circular(8)),
//                   child: Icon(Icons.repeat, color: Colors.blue.shade600)),
//               title: const Text('Mutasi Antar Gudang',
//                   style: TextStyle(fontWeight: FontWeight.bold)),
//               subtitle: const Text(
//                   'Pindahkan barang dari satu cabang ke cabang lain.'),
//               onTap: () {
//                 Get.back();
//                 _showTransferForm(context, controller);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // --- FORM STOCK OPNAME ---
//   void _showAdjustmentForm(
//       BuildContext context, InventoryController controller) {
//     String? selectedWarehouseId, selectedProductSku, selectedType = 'Penambahan';
//     final qtyController = TextEditingController();
//     final reasonController = TextEditingController();

//     Get.bottomSheet(
//       isScrollControlled: true,
//       backgroundColor: Colors.white,
//       shape: const RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
//       Padding(
//         padding: EdgeInsets.only(
//             bottom: MediaQuery.of(context).viewInsets.bottom,
//             left: 20,
//             right: 20,
//             top: 20),
//         child: SingleChildScrollView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               const Text('Form Penyesuaian Stok',
//                   style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Color(0xFF1E293B))),
//               const SizedBox(height: 16),
//               DropdownButtonFormField<String>(
//                 decoration: InputDecoration(
//                     labelText: 'Lokasi Gudang',
//                     border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                     contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 16, vertical: 12)),
//                 items: controller.warehouses
//                     .map((wh) => DropdownMenuItem<String>(
//                         value: wh.id.toString(),
//                         child: Text('[${wh.code}] ${wh.name}',
//                             style: const TextStyle(fontSize: 14))))
//                     .toList(),
//                 onChanged: (val) => selectedWarehouseId = val,
//               ),
//               const SizedBox(height: 12),
//               DropdownButtonFormField<String>(
//                 decoration: InputDecoration(
//                     labelText: 'Pilih Produk',
//                     border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                     contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 16, vertical: 12)),
//                 isExpanded: true,
//                 items: controller.products
//                     .map((p) => DropdownMenuItem<String>(
//                         value: p.sku,
//                         child: Text('[${p.sku}] ${p.name}',
//                             style: const TextStyle(fontSize: 14))))
//                     .toList(),
//                 onChanged: (val) => selectedProductSku = val,
//               ),
//               const SizedBox(height: 12),
//               Row(
//                 children: [
//                   Expanded(
//                     flex: 3,
//                     child: DropdownButtonFormField<String>(
//                       value: selectedType,
//                       decoration: InputDecoration(
//                           labelText: 'Tipe Mutasi',
//                           border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10)),
//                           contentPadding: const EdgeInsets.symmetric(
//                               horizontal: 16, vertical: 12)),
//                       items: const [
//                         DropdownMenuItem(
//                             value: 'Penambahan',
//                             child: Text('(+) Tambah',
//                                 style: TextStyle(
//                                     color: Colors.green,
//                                     fontWeight: FontWeight.bold))),
//                         DropdownMenuItem(
//                             value: 'Pengurangan',
//                             child: Text('(-) Kurang',
//                                 style: TextStyle(
//                                     color: Colors.red,
//                                     fontWeight: FontWeight.bold))),
//                       ],
//                       onChanged: (val) => selectedType = val,
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     flex: 2,
//                     child: TextField(
//                         controller: qtyController,
//                         keyboardType: TextInputType.number,
//                         decoration: InputDecoration(
//                             labelText: 'Kuantitas',
//                             border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(10)),
//                             contentPadding: const EdgeInsets.symmetric(
//                                 horizontal: 16, vertical: 12))),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 12),
//               TextField(
//                   controller: reasonController,
//                   maxLines: 2,
//                   decoration: InputDecoration(
//                       labelText: 'Alasan Penyesuaian',
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10)))),
//               const SizedBox(height: 24),
//               Obx(() => ElevatedButton(
//                     onPressed: controller.isSubmitting.value
//                         ? null
//                         : () {
//                             if (selectedWarehouseId == null ||
//                                 selectedProductSku == null ||
//                                 qtyController.text.isEmpty) {
//                               Get.snackbar('Validasi Gagal',
//                                   'Mohon lengkapi Gudang, Produk, dan Kuantitas',
//                                   backgroundColor: Colors.amber.shade100,
//                                   colorText: Colors.amber.shade900);
//                               return;
//                             }
//                             controller.submitAdjustment(
//                                 warehouseId: selectedWarehouseId!,
//                                 productSku: selectedProductSku!,
//                                 type: selectedType!,
//                                 quantity: qtyController.text.trim(),
//                                 reason: reasonController.text.trim().isEmpty
//                                     ? 'Penyesuaian Fisik Lapangan'
//                                     : reasonController.text.trim());
//                           },
//                     style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF0D9488),
//                         foregroundColor: Colors.white,
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10))),
//                     child: controller.isSubmitting.value
//                         ? const SizedBox(
//                             height: 20,
//                             width: 20,
//                             child: CircularProgressIndicator(
//                                 color: Colors.white, strokeWidth: 2))
//                         : const Text('Simpan & Jurnal',
//                             style: TextStyle(
//                                 fontSize: 16, fontWeight: FontWeight.bold)),
//                   )),
//               const SizedBox(height: 24),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // --- FORM MUTASI ANTAR GUDANG (TRANSFER) ---
//   void _showTransferForm(BuildContext context, InventoryController controller) {
//     String? fromWarehouseId, toWarehouseId, selectedProductSku;
//     final qtyController = TextEditingController();
//     final notesController = TextEditingController();

//     Get.bottomSheet(
//       isScrollControlled: true,
//       backgroundColor: Colors.white,
//       shape: const RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
//       Padding(
//         padding: EdgeInsets.only(
//             bottom: MediaQuery.of(context).viewInsets.bottom,
//             left: 20,
//             right: 20,
//             top: 20),
//         child: SingleChildScrollView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               Row(
//                 children: [
//                   Icon(Icons.repeat, color: Colors.blue.shade600),
//                   const SizedBox(width: 8),
//                   const Text('Transfer Antar Gudang',
//                       style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: Color(0xFF1E293B))),
//                 ],
//               ),
//               const SizedBox(height: 16),
//               DropdownButtonFormField<String>(
//                 decoration: InputDecoration(
//                     labelText: 'Gudang Asal (Keluar)',
//                     border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                     contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 16, vertical: 12),
//                     fillColor: Colors.red.shade50,
//                     filled: true),
//                 items: controller.warehouses
//                     .map((wh) => DropdownMenuItem<String>(
//                         value: wh.id.toString(),
//                         child: Text('[${wh.code}] ${wh.name}',
//                             style: const TextStyle(fontSize: 14))))
//                     .toList(),
//                 onChanged: (val) => fromWarehouseId = val,
//               ),
//               const SizedBox(height: 12),
//               DropdownButtonFormField<String>(
//                 decoration: InputDecoration(
//                     labelText: 'Gudang Tujuan (Masuk)',
//                     border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                     contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 16, vertical: 12),
//                     fillColor: Colors.green.shade50,
//                     filled: true),
//                 items: controller.warehouses
//                     .map((wh) => DropdownMenuItem<String>(
//                         value: wh.id.toString(),
//                         child: Text('[${wh.code}] ${wh.name}',
//                             style: const TextStyle(fontSize: 14))))
//                     .toList(),
//                 onChanged: (val) => toWarehouseId = val,
//               ),
//               const SizedBox(height: 12),
//               Row(
//                 children: [
//                   Expanded(
//                     flex: 2,
//                     child: DropdownButtonFormField<String>(
//                       decoration: InputDecoration(
//                           labelText: 'Pilih Produk',
//                           border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10)),
//                           contentPadding: const EdgeInsets.symmetric(
//                               horizontal: 16, vertical: 12)),
//                       isExpanded: true,
//                       items: controller.products
//                           .map((p) => DropdownMenuItem<String>(
//                               value: p.sku,
//                               child: Text('[${p.sku}] ${p.name}',
//                                   style: const TextStyle(fontSize: 14))))
//                           .toList(),
//                       onChanged: (val) => selectedProductSku = val,
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     flex: 1,
//                     child: TextField(
//                         controller: qtyController,
//                         keyboardType: TextInputType.number,
//                         decoration: InputDecoration(
//                             labelText: 'Jumlah',
//                             border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(10)),
//                             contentPadding: const EdgeInsets.symmetric(
//                                 horizontal: 16, vertical: 12))),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 12),
//               TextField(
//                   controller: notesController,
//                   maxLines: 2,
//                   decoration: InputDecoration(
//                       labelText: 'Catatan Pengiriman (Nopol, Supir, dsb)',
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10)))),
//               const SizedBox(height: 24),
//               Obx(() => ElevatedButton(
//                     onPressed: controller.isSubmitting.value
//                         ? null
//                         : () {
//                             if (fromWarehouseId == null ||
//                                 toWarehouseId == null ||
//                                 selectedProductSku == null ||
//                                 qtyController.text.isEmpty) {
//                               Get.snackbar('Validasi Gagal',
//                                   'Lengkapi seluruh data wajib!',
//                                   backgroundColor: Colors.amber.shade100,
//                                   colorText: Colors.amber.shade900);
//                               return;
//                             }
//                             if (fromWarehouseId == toWarehouseId) {
//                               Get.snackbar('Kesalahan',
//                                   'Gudang Asal dan Tujuan tidak boleh sama.',
//                                   backgroundColor: Colors.red.shade100,
//                                   colorText: Colors.red.shade900);
//                               return;
//                             }
//                             controller.submitTransfer(
//                                 fromWarehouseId: fromWarehouseId!,
//                                 toWarehouseId: toWarehouseId!,
//                                 productSku: selectedProductSku!,
//                                 quantity: qtyController.text.trim(),
//                                 notes: notesController.text.trim());
//                           },
//                     style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF2563EB),
//                         foregroundColor: Colors.white,
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10))),
//                     child: controller.isSubmitting.value
//                         ? const SizedBox(
//                             height: 20,
//                             width: 20,
//                             child: CircularProgressIndicator(
//                                 color: Colors.white, strokeWidth: 2))
//                         : const Text('Proses Pindahkan Stok',
//                             style: TextStyle(
//                                 fontSize: 16, fontWeight: FontWeight.bold)),
//                   )),
//               const SizedBox(height: 24),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:bmp_mobile/routes/app_pages.dart';
// import 'package:bmp_mobile/services/language_service.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../../controllers/inventory_controller.dart';

// void logout() async {
//   final prefs = await SharedPreferences.getInstance();
//   await prefs.remove('auth_token');
//   Get.offAllNamed(Routes.LOGIN);
// }

// class InventoryView extends StatelessWidget {
//   const InventoryView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(InventoryController());
//     final langService = Get.find<LanguageService>();

//     return Scaffold(
//       backgroundColor: const Color(0xFFF8FAFC),
//       appBar: AppBar(
//         title: Text('inv_title'.tr,
//             style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
//         backgroundColor: const Color(0xFF2563EB),
//         foregroundColor: Colors.white,
//         elevation: 0,
//         actions: [
//           Obx(() => TextButton(
//                 onPressed: langService.toggleLanguage,
//                 child: Container(
//                   padding:
//                       const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.2),
//                     borderRadius: BorderRadius.circular(6),
//                   ),
//                   child: Text(
//                     langService.isIndonesian ? 'ID' : 'EN',
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 12,
//                     ),
//                   ),
//                 ),
//               )),
//           IconButton(
//             icon: const Icon(Icons.logout, color: Colors.white),
//             tooltip: 'logout'.tr,
//             onPressed: () {
//               Get.defaultDialog(
//                 title: 'logout_confirm_title'.tr,
//                 middleText: 'logout_confirm_msg'.tr,
//                 textCancel: 'cancel'.tr,
//                 textConfirm: 'yes_logout'.tr,
//                 confirmTextColor: Colors.white,
//                 buttonColor: Colors.red,
//                 onConfirm: () => logout(),
//               );
//             },
//           )
//         ],
//       ),
//       body: Column(
//         children: [
//           // Banner Status Offline / Antrean Sinkronisasi
//           Obx(() {
//             final sync = controller.syncService;
//             if (sync.isOnline.value && sync.pendingCount.value == 0) {
//               return const SizedBox.shrink();
//             }

//             final bool online = sync.isOnline.value;
//             return Container(
//               width: double.infinity,
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//               color: online ? Colors.amber.shade100 : Colors.red.shade100,
//               child: Row(
//                 children: [
//                   Icon(
//                     online ? Icons.cloud_upload : Icons.wifi_off,
//                     size: 18,
//                     color: online ? Colors.amber.shade900 : Colors.red.shade900,
//                   ),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: Text(
//                       !online
//                           ? 'offline_mode_queue'.trParams(
//                               {'count': '${sync.pendingCount.value}'})
//                           : 'pending_sync_msg'.trParams(
//                               {'count': '${sync.pendingCount.value}'}),
//                       style: TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.bold,
//                         color: online
//                             ? Colors.amber.shade900
//                             : Colors.red.shade900,
//                       ),
//                     ),
//                   ),
//                   if (online && !sync.isSyncing.value)
//                     TextButton(
//                       onPressed: sync.syncPendingQueue,
//                       style: TextButton.styleFrom(
//                         padding: const EdgeInsets.symmetric(horizontal: 8),
//                         minimumSize: const Size(50, 28),
//                       ),
//                       child: Text('sync'.tr,
//                           style: const TextStyle(fontWeight: FontWeight.bold)),
//                     ),
//                   if (sync.isSyncing.value)
//                     const SizedBox(
//                       width: 16,
//                       height: 16,
//                       child: CircularProgressIndicator(strokeWidth: 2),
//                     ),
//                 ],
//               ),
//             );
//           }),

//           // Daftar Riwayat Pergerakan Stok
//           Expanded(
//             child: Obx(() {
//               if (controller.isLoading.value &&
//                   controller.adjustments.isEmpty) {
//                 return const Center(
//                     child: CircularProgressIndicator(color: Color(0xFF2563EB)));
//               }

//               if (controller.adjustments.isEmpty) {
//                 return Center(
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(Icons.archive_outlined,
//                           size: 64, color: Colors.grey.shade400),
//                       const SizedBox(height: 16),
//                       Text('inv_empty_history'.tr,
//                           style: TextStyle(
//                               color: Colors.grey.shade600,
//                               fontWeight: FontWeight.w500)),
//                     ],
//                   ),
//                 );
//               }

//               return RefreshIndicator(
//                 onRefresh: controller.fetchHistory,
//                 color: const Color(0xFF2563EB),
//                 child: ListView.builder(
//                   padding: const EdgeInsets.only(
//                       top: 8, left: 16, right: 16, bottom: 80),
//                   itemCount: controller.adjustments.length,
//                   itemBuilder: (context, index) {
//                     final adj = controller.adjustments[index];

//                     return Card(
//                       elevation: 0,
//                       color: Colors.white,
//                       shape: RoundedRectangleBorder(
//                         side: BorderSide(
//                           color: adj.isPendingSync
//                               ? Colors.amber.shade400
//                               : Colors.grey.shade200,
//                         ),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       margin: const EdgeInsets.only(bottom: 12),
//                       child: Padding(
//                         padding: const EdgeInsets.all(16.0),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Container(
//                                   padding: const EdgeInsets.symmetric(
//                                       horizontal: 8, vertical: 4),
//                                   decoration: BoxDecoration(
//                                     color: adj.isTransfer
//                                         ? Colors.blue.shade50
//                                         : (adj.isAdd
//                                             ? Colors.green.shade50
//                                             : Colors.red.shade50),
//                                     borderRadius: BorderRadius.circular(6),
//                                   ),
//                                   child: Row(
//                                     children: [
//                                       Icon(
//                                         adj.isTransfer
//                                             ? Icons.repeat
//                                             : (adj.isAdd
//                                                 ? Icons.arrow_upward
//                                                 : Icons.arrow_downward),
//                                         size: 14,
//                                         color: adj.isTransfer
//                                             ? Colors.blue.shade700
//                                             : (adj.isAdd
//                                                 ? Colors.green.shade700
//                                                 : Colors.red.shade700),
//                                       ),
//                                       const SizedBox(width: 4),
//                                       Text(
//                                         adj.isTransfer
//                                             ? 'inv_badge_transfer'.tr
//                                             : (adj.isAdd
//                                                 ? 'inv_badge_add'.tr
//                                                 : 'inv_badge_sub'.tr),
//                                         style: TextStyle(
//                                           fontSize: 10,
//                                           fontWeight: FontWeight.bold,
//                                           color: adj.isTransfer
//                                               ? Colors.blue.shade700
//                                               : (adj.isAdd
//                                                   ? Colors.green.shade700
//                                                   : Colors.red.shade700),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 Row(
//                                   children: [
//                                     if (adj.isPendingSync) ...[
//                                       Container(
//                                         padding: const EdgeInsets.symmetric(
//                                             horizontal: 6, vertical: 2),
//                                         decoration: BoxDecoration(
//                                           color: Colors.amber.shade100,
//                                           borderRadius:
//                                               BorderRadius.circular(4),
//                                         ),
//                                         child: Text(
//                                           'waiting_sync'.tr,
//                                           style: TextStyle(
//                                             fontSize: 9,
//                                             fontWeight: FontWeight.bold,
//                                             color: Colors.amber.shade900,
//                                           ),
//                                         ),
//                                       ),
//                                       const SizedBox(width: 8),
//                                     ],
//                                     Text(adj.date,
//                                         style: TextStyle(
//                                             fontSize: 12,
//                                             color: Colors.grey.shade500,
//                                             fontWeight: FontWeight.w600)),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(height: 12),
//                             Text(
//                               '[${adj.productSku}] ${adj.productName}',
//                               style: const TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 15,
//                                   color: Color(0xFF1E293B)),
//                             ),
//                             const SizedBox(height: 4),
//                             Text(
//                               'inv_location'
//                                   .trParams({'name': adj.warehouseName}),
//                               style: TextStyle(
//                                   fontSize: 13,
//                                   color: Colors.grey.shade600,
//                                   fontWeight: FontWeight.w500),
//                             ),
//                             const Divider(height: 24),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Expanded(
//                                   child: Text(
//                                     '"${adj.reason}"',
//                                     style: const TextStyle(
//                                         fontSize: 12,
//                                         fontStyle: FontStyle.italic,
//                                         color: Colors.grey),
//                                     maxLines: 2,
//                                     overflow: TextOverflow.ellipsis,
//                                   ),
//                                 ),
//                                 Text(
//                                   '${adj.quantity} ${adj.productUnit}',
//                                   style: const TextStyle(
//                                       fontSize: 18,
//                                       fontWeight: FontWeight.w900,
//                                       color: Color(0xFF0F172A)),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               );
//             }),
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () => _showActionPicker(context, controller),
//         backgroundColor: const Color(0xFF2563EB),
//         foregroundColor: Colors.white,
//         child: const Icon(Icons.add),
//       ),
//     );
//   }

//   // --- LACI MENU (ACTION PICKER) ---
//   void _showActionPicker(BuildContext context, InventoryController controller) {
//     Get.bottomSheet(
//       Container(
//         padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
//         decoration: const BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             Text('inv_choose_action'.tr,
//                 style:
//                     const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 textAlign: TextAlign.center),
//             const SizedBox(height: 16),
//             ListTile(
//               leading: Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                       color: Colors.teal.shade50,
//                       borderRadius: BorderRadius.circular(8)),
//                   child: Icon(Icons.inventory, color: Colors.teal.shade600)),
//               title: Text('inv_opname_title'.tr,
//                   style: const TextStyle(fontWeight: FontWeight.bold)),
//               subtitle: Text('inv_opname_sub'.tr),
//               onTap: () {
//                 Get.back();
//                 _showAdjustmentForm(context, controller);
//               },
//             ),
//             const Divider(),
//             ListTile(
//               leading: Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                       color: Colors.blue.shade50,
//                       borderRadius: BorderRadius.circular(8)),
//                   child: Icon(Icons.repeat, color: Colors.blue.shade600)),
//               title: Text('inv_transfer_title'.tr,
//                   style: const TextStyle(fontWeight: FontWeight.bold)),
//               subtitle: Text('inv_transfer_sub'.tr),
//               onTap: () {
//                 Get.back();
//                 _showTransferForm(context, controller);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // --- FORM STOCK OPNAME ---
//   void _showAdjustmentForm(
//       BuildContext context, InventoryController controller) {
//     String? selectedWarehouseId, selectedProductSku, selectedType = 'Penambahan';
//     final qtyController = TextEditingController();
//     final reasonController = TextEditingController();

//     Get.bottomSheet(
//       isScrollControlled: true,
//       backgroundColor: Colors.white,
//       shape: const RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
//       Padding(
//         padding: EdgeInsets.only(
//             bottom: MediaQuery.of(context).viewInsets.bottom,
//             left: 20,
//             right: 20,
//             top: 20),
//         child: SingleChildScrollView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               Text('inv_adj_form_title'.tr,
//                   style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Color(0xFF1E293B))),
//               const SizedBox(height: 16),
//               DropdownButtonFormField<String>(
//                 decoration: InputDecoration(
//                     labelText: 'inv_warehouse_loc'.tr,
//                     border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                     contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 16, vertical: 12)),
//                 items: controller.warehouses
//                     .map((wh) => DropdownMenuItem<String>(
//                         value: wh.id.toString(),
//                         child: Text('[${wh.code}] ${wh.name}',
//                             style: const TextStyle(fontSize: 14))))
//                     .toList(),
//                 onChanged: (val) => selectedWarehouseId = val,
//               ),
//               const SizedBox(height: 12),
//               DropdownButtonFormField<String>(
//                 decoration: InputDecoration(
//                     labelText: 'inv_select_product'.tr,
//                     border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                     contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 16, vertical: 12)),
//                 isExpanded: true,
//                 items: controller.products
//                     .map((p) => DropdownMenuItem<String>(
//                         value: p.sku,
//                         child: Text('[${p.sku}] ${p.name}',
//                             style: const TextStyle(fontSize: 14))))
//                     .toList(),
//                 onChanged: (val) => selectedProductSku = val,
//               ),
//               const SizedBox(height: 12),
//               Row(
//                 children: [
//                   Expanded(
//                     flex: 3,
//                     child: DropdownButtonFormField<String>(
//                       value: selectedType,
//                       decoration: InputDecoration(
//                           labelText: 'inv_mutation_type'.tr,
//                           border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10)),
//                           contentPadding: const EdgeInsets.symmetric(
//                               horizontal: 16, vertical: 12)),
//                       items: [
//                         DropdownMenuItem(
//                             value: 'Penambahan',
//                             child: Text('inv_type_add'.tr,
//                                 style: const TextStyle(
//                                     color: Colors.green,
//                                     fontWeight: FontWeight.bold))),
//                         DropdownMenuItem(
//                             value: 'Pengurangan',
//                             child: Text('inv_type_sub'.tr,
//                                 style: const TextStyle(
//                                     color: Colors.red,
//                                     fontWeight: FontWeight.bold))),
//                       ],
//                       onChanged: (val) => selectedType = val,
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     flex: 2,
//                     child: TextField(
//                         controller: qtyController,
//                         keyboardType: TextInputType.number,
//                         decoration: InputDecoration(
//                             labelText: 'inv_quantity'.tr,
//                             border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(10)),
//                             contentPadding: const EdgeInsets.symmetric(
//                                 horizontal: 16, vertical: 12))),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 12),
//               TextField(
//                   controller: reasonController,
//                   maxLines: 2,
//                   decoration: InputDecoration(
//                       labelText: 'inv_adj_reason'.tr,
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10)))),
//               const SizedBox(height: 24),
//               Obx(() => ElevatedButton(
//                     onPressed: controller.isSubmitting.value
//                         ? null
//                         : () {
//                             if (selectedWarehouseId == null ||
//                                 selectedProductSku == null ||
//                                 qtyController.text.isEmpty) {
//                               Get.snackbar('validation_failed'.tr,
//                                   'inv_adj_validation_msg'.tr,
//                                   backgroundColor: Colors.amber.shade100,
//                                   colorText: Colors.amber.shade900);
//                               return;
//                             }
//                             controller.submitAdjustment(
//                                 warehouseId: selectedWarehouseId!,
//                                 productSku: selectedProductSku!,
//                                 type: selectedType!,
//                                 quantity: qtyController.text.trim(),
//                                 reason: reasonController.text.trim().isEmpty
//                                     ? 'inv_default_reason'.tr
//                                     : reasonController.text.trim());
//                           },
//                     style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF0D9488),
//                         foregroundColor: Colors.white,
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10))),
//                     child: controller.isSubmitting.value
//                         ? const SizedBox(
//                             height: 20,
//                             width: 20,
//                             child: CircularProgressIndicator(
//                                 color: Colors.white, strokeWidth: 2))
//                         : Text('inv_save_journal'.tr,
//                             style: const TextStyle(
//                                 fontSize: 16, fontWeight: FontWeight.bold)),
//                   )),
//               const SizedBox(height: 24),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // --- FORM MUTASI ANTAR GUDANG (TRANSFER) ---
//   void _showTransferForm(BuildContext context, InventoryController controller) {
//     String? fromWarehouseId, toWarehouseId, selectedProductSku;
//     final qtyController = TextEditingController();
//     final notesController = TextEditingController();

//     Get.bottomSheet(
//       isScrollControlled: true,
//       backgroundColor: Colors.white,
//       shape: const RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
//       Padding(
//         padding: EdgeInsets.only(
//             bottom: MediaQuery.of(context).viewInsets.bottom,
//             left: 20,
//             right: 20,
//             top: 20),
//         child: SingleChildScrollView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               Row(
//                 children: [
//                   Icon(Icons.repeat, color: Colors.blue.shade600),
//                   const SizedBox(width: 8),
//                   Text('inv_transfer_form_title'.tr,
//                       style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: Color(0xFF1E293B))),
//                 ],
//               ),
//               const SizedBox(height: 16),
//               DropdownButtonFormField<String>(
//                 decoration: InputDecoration(
//                     labelText: 'inv_from_warehouse'.tr,
//                     border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                     contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 16, vertical: 12),
//                     fillColor: Colors.red.shade50,
//                     filled: true),
//                 items: controller.warehouses
//                     .map((wh) => DropdownMenuItem<String>(
//                         value: wh.id.toString(),
//                         child: Text('[${wh.code}] ${wh.name}',
//                             style: const TextStyle(fontSize: 14))))
//                     .toList(),
//                 onChanged: (val) => fromWarehouseId = val,
//               ),
//               const SizedBox(height: 12),
//               DropdownButtonFormField<String>(
//                 decoration: InputDecoration(
//                     labelText: 'inv_to_warehouse'.tr,
//                     border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                     contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 16, vertical: 12),
//                     fillColor: Colors.green.shade50,
//                     filled: true),
//                 items: controller.warehouses
//                     .map((wh) => DropdownMenuItem<String>(
//                         value: wh.id.toString(),
//                         child: Text('[${wh.code}] ${wh.name}',
//                             style: const TextStyle(fontSize: 14))))
//                     .toList(),
//                 onChanged: (val) => toWarehouseId = val,
//               ),
//               const SizedBox(height: 12),
//               Row(
//                 children: [
//                   Expanded(
//                     flex: 2,
//                     child: DropdownButtonFormField<String>(
//                       decoration: InputDecoration(
//                           labelText: 'inv_select_product'.tr,
//                           border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10)),
//                           contentPadding: const EdgeInsets.symmetric(
//                               horizontal: 16, vertical: 12)),
//                       isExpanded: true,
//                       items: controller.products
//                           .map((p) => DropdownMenuItem<String>(
//                               value: p.sku,
//                               child: Text('[${p.sku}] ${p.name}',
//                                   style: const TextStyle(fontSize: 14))))
//                           .toList(),
//                       onChanged: (val) => selectedProductSku = val,
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     flex: 1,
//                     child: TextField(
//                         controller: qtyController,
//                         keyboardType: TextInputType.number,
//                         decoration: InputDecoration(
//                             labelText: 'inv_amount_qty'.tr,
//                             border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(10)),
//                             contentPadding: const EdgeInsets.symmetric(
//                                 horizontal: 16, vertical: 12))),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 12),
//               TextField(
//                   controller: notesController,
//                   maxLines: 2,
//                   decoration: InputDecoration(
//                       labelText: 'inv_transfer_notes'.tr,
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10)))),
//               const SizedBox(height: 24),
//               Obx(() => ElevatedButton(
//                     onPressed: controller.isSubmitting.value
//                         ? null
//                         : () {
//                             if (fromWarehouseId == null ||
//                                 toWarehouseId == null ||
//                                 selectedProductSku == null ||
//                                 qtyController.text.isEmpty) {
//                               Get.snackbar('validation_failed'.tr,
//                                   'inv_transfer_validation_msg'.tr,
//                                   backgroundColor: Colors.amber.shade100,
//                                   colorText: Colors.amber.shade900);
//                               return;
//                             }
//                             if (fromWarehouseId == toWarehouseId) {
//                               Get.snackbar('error_title'.tr,
//                                   'inv_same_warehouse_err'.tr,
//                                   backgroundColor: Colors.red.shade100,
//                                   colorText: Colors.red.shade900);
//                               return;
//                             }
//                             controller.submitTransfer(
//                                 fromWarehouseId: fromWarehouseId!,
//                                 toWarehouseId: toWarehouseId!,
//                                 productSku: selectedProductSku!,
//                                 quantity: qtyController.text.trim(),
//                                 notes: notesController.text.trim());
//                           },
//                     style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF2563EB),
//                         foregroundColor: Colors.white,
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10))),
//                     child: controller.isSubmitting.value
//                         ? const SizedBox(
//                             height: 20,
//                             width: 20,
//                             child: CircularProgressIndicator(
//                                 color: Colors.white, strokeWidth: 2))
//                         : Text('inv_process_transfer'.tr,
//                             style: const TextStyle(
//                                 fontSize: 16, fontWeight: FontWeight.bold)),
//                   )),
//               const SizedBox(height: 24),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:bmp_mobile/routes/app_pages.dart';
// import 'package:bmp_mobile/services/language_service.dart';
// import 'package:bmp_mobile/services/theme_service.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../../controllers/inventory_controller.dart';

// void logout() async {
//   final prefs = await SharedPreferences.getInstance();
//   await prefs.remove('auth_token');
//   Get.offAllNamed(Routes.LOGIN);
// }

// class InventoryView extends StatelessWidget {
//   const InventoryView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(InventoryController());
//     final langService = Get.find<LanguageService>();
//     final themeService = Get.find<ThemeService>();
//     final isDark = Theme.of(context).brightness == Brightness.dark;

//     // Palet warna dinamis
//     final bgColor = isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC);
//     final cardColor = isDark ? const Color(0xFF1E293B) : Colors.white;
//     final borderColor =
//         isDark ? const Color(0xFF334155) : Colors.grey.shade200;
//     final textPrimary =
//         isDark ? const Color(0xFFF8FAFC) : const Color(0xFF1E293B);
//     final textSecondary =
//         isDark ? const Color(0xFF94A3B8) : Colors.grey.shade600;

//     return Scaffold(
//       backgroundColor: bgColor,
//       appBar: AppBar(
//         title: Text('inv_title'.tr,
//             style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
//         backgroundColor:
//             isDark ? const Color(0xFF1E293B) : const Color(0xFF2563EB),
//         foregroundColor: Colors.white,
//         elevation: 0,
//         actions: [
//           // Tombol Ganti Tema (Dark / Light Mode)
//           Obx(() => IconButton(
//                 icon: Icon(
//                   themeService.isDarkMode.value
//                       ? Icons.light_mode_rounded
//                       : Icons.dark_mode_rounded,
//                   color: Colors.white,
//                 ),
//                 tooltip: themeService.isDarkMode.value
//                     ? 'Light Mode'
//                     : 'Dark Mode',
//                 onPressed: themeService.toggleTheme,
//               )),
//           // Tombol Ganti Bahasa (ID / EN)
//           Obx(() => TextButton(
//                 onPressed: langService.toggleLanguage,
//                 child: Container(
//                   padding:
//                       const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.2),
//                     borderRadius: BorderRadius.circular(6),
//                   ),
//                   child: Text(
//                     langService.isIndonesian ? 'ID' : 'EN',
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 12,
//                     ),
//                   ),
//                 ),
//               )),
//           IconButton(
//             icon: const Icon(Icons.logout, color: Colors.white),
//             tooltip: 'logout'.tr,
//             onPressed: () {
//               Get.defaultDialog(
//                 title: 'logout_confirm_title'.tr,
//                 middleText: 'logout_confirm_msg'.tr,
//                 textCancel: 'cancel'.tr,
//                 textConfirm: 'yes_logout'.tr,
//                 confirmTextColor: Colors.white,
//                 buttonColor: Colors.red,
//                 onConfirm: () => logout(),
//               );
//             },
//           )
//         ],
//       ),
//       body: Column(
//         children: [
//           // Banner Status Offline / Antrean Sinkronisasi
//           Obx(() {
//             final sync = controller.syncService;
//             if (sync.isOnline.value && sync.pendingCount.value == 0) {
//               return const SizedBox.shrink();
//             }

//             final bool online = sync.isOnline.value;
//             return Container(
//               width: double.infinity,
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//               color: online
//                   ? (isDark
//                       ? Colors.amber.shade900.withOpacity(0.3)
//                       : Colors.amber.shade100)
//                   : (isDark
//                       ? Colors.red.shade900.withOpacity(0.3)
//                       : Colors.red.shade100),
//               child: Row(
//                 children: [
//                   Icon(
//                     online ? Icons.cloud_upload : Icons.wifi_off,
//                     size: 18,
//                     color: online
//                         ? (isDark
//                             ? Colors.amber.shade300
//                             : Colors.amber.shade900)
//                         : (isDark ? Colors.red.shade300 : Colors.red.shade900),
//                   ),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: Text(
//                       !online
//                           ? 'offline_mode_queue'.trParams(
//                               {'count': '${sync.pendingCount.value}'})
//                           : 'pending_sync_msg'.trParams(
//                               {'count': '${sync.pendingCount.value}'}),
//                       style: TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.bold,
//                         color: online
//                             ? (isDark
//                                 ? Colors.amber.shade200
//                                 : Colors.amber.shade900)
//                             : (isDark
//                                 ? Colors.red.shade200
//                                 : Colors.red.shade900),
//                       ),
//                     ),
//                   ),
//                   if (online && !sync.isSyncing.value)
//                     TextButton(
//                       onPressed: sync.syncPendingQueue,
//                       style: TextButton.styleFrom(
//                         padding: const EdgeInsets.symmetric(horizontal: 8),
//                         minimumSize: const Size(50, 28),
//                       ),
//                       child: Text('sync'.tr,
//                           style: const TextStyle(fontWeight: FontWeight.bold)),
//                     ),
//                   if (sync.isSyncing.value)
//                     const SizedBox(
//                       width: 16,
//                       height: 16,
//                       child: CircularProgressIndicator(strokeWidth: 2),
//                     ),
//                 ],
//               ),
//             );
//           }),

//           // Daftar Riwayat Pergerakan Stok
//           Expanded(
//             child: Obx(() {
//               if (controller.isLoading.value &&
//                   controller.adjustments.isEmpty) {
//                 return const Center(
//                     child: CircularProgressIndicator(color: Color(0xFF2563EB)));
//               }

//               if (controller.adjustments.isEmpty) {
//                 return Center(
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(Icons.archive_outlined,
//                           size: 64,
//                           color: isDark
//                               ? const Color(0xFF475569)
//                               : Colors.grey.shade400),
//                       const SizedBox(height: 16),
//                       Text('inv_empty_history'.tr,
//                           style: TextStyle(
//                               color: textSecondary,
//                               fontWeight: FontWeight.w500)),
//                     ],
//                   ),
//                 );
//               }

//               return RefreshIndicator(
//                 onRefresh: controller.fetchHistory,
//                 color: const Color(0xFF2563EB),
//                 child: ListView.builder(
//                   padding: const EdgeInsets.only(
//                       top: 8, left: 16, right: 16, bottom: 80),
//                   itemCount: controller.adjustments.length,
//                   itemBuilder: (context, index) {
//                     final adj = controller.adjustments[index];

//                     return Card(
//                       elevation: 0,
//                       color: cardColor,
//                       shape: RoundedRectangleBorder(
//                         side: BorderSide(
//                           color: adj.isPendingSync
//                               ? Colors.amber.shade400
//                               : borderColor,
//                         ),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       margin: const EdgeInsets.only(bottom: 12),
//                       child: Padding(
//                         padding: const EdgeInsets.all(16.0),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Container(
//                                   padding: const EdgeInsets.symmetric(
//                                       horizontal: 8, vertical: 4),
//                                   decoration: BoxDecoration(
//                                     color: adj.isTransfer
//                                         ? (isDark
//                                             ? Colors.blue.shade900
//                                                 .withOpacity(0.4)
//                                             : Colors.blue.shade50)
//                                         : (adj.isAdd
//                                             ? (isDark
//                                                 ? Colors.green.shade900
//                                                     .withOpacity(0.4)
//                                                 : Colors.green.shade50)
//                                             : (isDark
//                                                 ? Colors.red.shade900
//                                                     .withOpacity(0.4)
//                                                 : Colors.red.shade50)),
//                                     borderRadius: BorderRadius.circular(6),
//                                   ),
//                                   child: Row(
//                                     children: [
//                                       Icon(
//                                         adj.isTransfer
//                                             ? Icons.repeat
//                                             : (adj.isAdd
//                                                 ? Icons.arrow_upward
//                                                 : Icons.arrow_downward),
//                                         size: 14,
//                                         color: adj.isTransfer
//                                             ? (isDark
//                                                 ? Colors.blue.shade300
//                                                 : Colors.blue.shade700)
//                                             : (adj.isAdd
//                                                 ? (isDark
//                                                     ? Colors.green.shade300
//                                                     : Colors.green.shade700)
//                                                 : (isDark
//                                                     ? Colors.red.shade300
//                                                     : Colors.red.shade700)),
//                                       ),
//                                       const SizedBox(width: 4),
//                                       Text(
//                                         adj.isTransfer
//                                             ? 'inv_badge_transfer'.tr
//                                             : (adj.isAdd
//                                                 ? 'inv_badge_add'.tr
//                                                 : 'inv_badge_sub'.tr),
//                                         style: TextStyle(
//                                           fontSize: 10,
//                                           fontWeight: FontWeight.bold,
//                                           color: adj.isTransfer
//                                               ? (isDark
//                                                   ? Colors.blue.shade300
//                                                   : Colors.blue.shade700)
//                                               : (adj.isAdd
//                                                   ? (isDark
//                                                       ? Colors.green.shade300
//                                                       : Colors.green.shade700)
//                                                   : (isDark
//                                                       ? Colors.red.shade300
//                                                       : Colors.red.shade700)),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 Row(
//                                   children: [
//                                     if (adj.isPendingSync) ...[
//                                       Container(
//                                         padding: const EdgeInsets.symmetric(
//                                             horizontal: 6, vertical: 2),
//                                         decoration: BoxDecoration(
//                                           color: isDark
//                                               ? Colors.amber.shade900
//                                                   .withOpacity(0.5)
//                                               : Colors.amber.shade100,
//                                           borderRadius:
//                                               BorderRadius.circular(4),
//                                         ),
//                                         child: Text(
//                                           'waiting_sync'.tr,
//                                           style: TextStyle(
//                                             fontSize: 9,
//                                             fontWeight: FontWeight.bold,
//                                             color: isDark
//                                                 ? Colors.amber.shade200
//                                                 : Colors.amber.shade900,
//                                           ),
//                                         ),
//                                       ),
//                                       const SizedBox(width: 8),
//                                     ],
//                                     Text(adj.date,
//                                         style: TextStyle(
//                                             fontSize: 12,
//                                             color: textSecondary,
//                                             fontWeight: FontWeight.w600)),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(height: 12),
//                             Text(
//                               '[${adj.productSku}] ${adj.productName}',
//                               style: TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 15,
//                                   color: textPrimary),
//                             ),
//                             const SizedBox(height: 4),
//                             Text(
//                               'inv_location'
//                                   .trParams({'name': adj.warehouseName}),
//                               style: TextStyle(
//                                   fontSize: 13,
//                                   color: textSecondary,
//                                   fontWeight: FontWeight.w500),
//                             ),
//                             Divider(height: 24, color: borderColor),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Expanded(
//                                   child: Text(
//                                     '"${adj.reason}"',
//                                     style: TextStyle(
//                                         fontSize: 12,
//                                         fontStyle: FontStyle.italic,
//                                         color: textSecondary),
//                                     maxLines: 2,
//                                     overflow: TextOverflow.ellipsis,
//                                   ),
//                                 ),
//                                 Text(
//                                   '${adj.quantity} ${adj.productUnit}',
//                                   style: TextStyle(
//                                       fontSize: 18,
//                                       fontWeight: FontWeight.w900,
//                                       color: textPrimary),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               );
//             }),
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () => _showActionPicker(context, controller),
//         backgroundColor: const Color(0xFF2563EB),
//         foregroundColor: Colors.white,
//         child: const Icon(Icons.add),
//       ),
//     );
//   }

//   // --- LACI MENU (ACTION PICKER) ---
//   void _showActionPicker(BuildContext context, InventoryController controller) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     final sheetBg = isDark ? const Color(0xFF1E293B) : Colors.white;
//     final textPrimary =
//         isDark ? const Color(0xFFF8FAFC) : const Color(0xFF1E293B);
//     final textSecondary =
//         isDark ? const Color(0xFF94A3B8) : Colors.grey.shade600;

//     Get.bottomSheet(
//       Container(
//         padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
//         decoration: BoxDecoration(
//           color: sheetBg,
//           borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             Text('inv_choose_action'.tr,
//                 style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: textPrimary),
//                 textAlign: TextAlign.center),
//             const SizedBox(height: 16),
//             ListTile(
//               leading: Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                       color: isDark
//                           ? Colors.teal.shade900.withOpacity(0.4)
//                           : Colors.teal.shade50,
//                       borderRadius: BorderRadius.circular(8)),
//                   child: Icon(Icons.inventory,
//                       color:
//                           isDark ? Colors.teal.shade300 : Colors.teal.shade600)),
//               title: Text('inv_opname_title'.tr,
//                   style: TextStyle(
//                       fontWeight: FontWeight.bold, color: textPrimary)),
//               subtitle: Text('inv_opname_sub'.tr,
//                   style: TextStyle(color: textSecondary)),
//               onTap: () {
//                 Get.back();
//                 _showAdjustmentForm(context, controller);
//               },
//             ),
//             Divider(color: isDark ? const Color(0xFF334155) : null),
//             ListTile(
//               leading: Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                       color: isDark
//                           ? Colors.blue.shade900.withOpacity(0.4)
//                           : Colors.blue.shade50,
//                       borderRadius: BorderRadius.circular(8)),
//                   child: Icon(Icons.repeat,
//                       color:
//                           isDark ? Colors.blue.shade300 : Colors.blue.shade600)),
//               title: Text('inv_transfer_title'.tr,
//                   style: TextStyle(
//                       fontWeight: FontWeight.bold, color: textPrimary)),
//               subtitle: Text('inv_transfer_sub'.tr,
//                   style: TextStyle(color: textSecondary)),
//               onTap: () {
//                 Get.back();
//                 _showTransferForm(context, controller);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // --- FORM STOCK OPNAME ---
//   void _showAdjustmentForm(
//       BuildContext context, InventoryController controller) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     final sheetBg = isDark ? const Color(0xFF1E293B) : Colors.white;
//     final textPrimary =
//         isDark ? const Color(0xFFF8FAFC) : const Color(0xFF1E293B);

//     String? selectedWarehouseId, selectedProductSku, selectedType = 'Penambahan';
//     final qtyController = TextEditingController();
//     final reasonController = TextEditingController();

//     Get.bottomSheet(
//       isScrollControlled: true,
//       backgroundColor: sheetBg,
//       shape: const RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
//       Padding(
//         padding: EdgeInsets.only(
//             bottom: MediaQuery.of(context).viewInsets.bottom,
//             left: 20,
//             right: 20,
//             top: 20),
//         child: SingleChildScrollView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               Text('inv_adj_form_title'.tr,
//                   style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: textPrimary)),
//               const SizedBox(height: 16),
//               DropdownButtonFormField<String>(
//                 dropdownColor: sheetBg,
//                 decoration: InputDecoration(
//                     labelText: 'inv_warehouse_loc'.tr,
//                     border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                     contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 16, vertical: 12)),
//                 items: controller.warehouses
//                     .map((wh) => DropdownMenuItem<String>(
//                         value: wh.id.toString(),
//                         child: Text('[${wh.code}] ${wh.name}',
//                             style: const TextStyle(fontSize: 14))))
//                     .toList(),
//                 onChanged: (val) => selectedWarehouseId = val,
//               ),
//               const SizedBox(height: 12),
//               DropdownButtonFormField<String>(
//                 dropdownColor: sheetBg,
//                 decoration: InputDecoration(
//                     labelText: 'inv_select_product'.tr,
//                     border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                     contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 16, vertical: 12)),
//                 isExpanded: true,
//                 items: controller.products
//                     .map((p) => DropdownMenuItem<String>(
//                         value: p.sku,
//                         child: Text('[${p.sku}] ${p.name}',
//                             style: const TextStyle(fontSize: 14))))
//                     .toList(),
//                 onChanged: (val) => selectedProductSku = val,
//               ),
//               const SizedBox(height: 12),
//               Row(
//                 children: [
//                   Expanded(
//                     flex: 3,
//                     child: DropdownButtonFormField<String>(
//                       dropdownColor: sheetBg,
//                       value: selectedType,
//                       decoration: InputDecoration(
//                           labelText: 'inv_mutation_type'.tr,
//                           border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10)),
//                           contentPadding: const EdgeInsets.symmetric(
//                               horizontal: 16, vertical: 12)),
//                       items: [
//                         DropdownMenuItem(
//                             value: 'Penambahan',
//                             child: Text('inv_type_add'.tr,
//                                 style: const TextStyle(
//                                     color: Colors.green,
//                                     fontWeight: FontWeight.bold))),
//                         DropdownMenuItem(
//                             value: 'Pengurangan',
//                             child: Text('inv_type_sub'.tr,
//                                 style: const TextStyle(
//                                     color: Colors.red,
//                                     fontWeight: FontWeight.bold))),
//                       ],
//                       onChanged: (val) => selectedType = val,
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     flex: 2,
//                     child: TextField(
//                         controller: qtyController,
//                         keyboardType: TextInputType.number,
//                         decoration: InputDecoration(
//                             labelText: 'inv_quantity'.tr,
//                             border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(10)),
//                             contentPadding: const EdgeInsets.symmetric(
//                                 horizontal: 16, vertical: 12))),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 12),
//               TextField(
//                   controller: reasonController,
//                   maxLines: 2,
//                   decoration: InputDecoration(
//                       labelText: 'inv_adj_reason'.tr,
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10)))),
//               const SizedBox(height: 24),
//               Obx(() => ElevatedButton(
//                     onPressed: controller.isSubmitting.value
//                         ? null
//                         : () {
//                             if (selectedWarehouseId == null ||
//                                 selectedProductSku == null ||
//                                 qtyController.text.isEmpty) {
//                               Get.snackbar('validation_failed'.tr,
//                                   'inv_adj_validation_msg'.tr,
//                                   backgroundColor: Colors.amber.shade100,
//                                   colorText: Colors.amber.shade900);
//                               return;
//                             }
//                             controller.submitAdjustment(
//                                 warehouseId: selectedWarehouseId!,
//                                 productSku: selectedProductSku!,
//                                 type: selectedType!,
//                                 quantity: qtyController.text.trim(),
//                                 reason: reasonController.text.trim().isEmpty
//                                     ? 'inv_default_reason'.tr
//                                     : reasonController.text.trim());
//                           },
//                     style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF0D9488),
//                         foregroundColor: Colors.white,
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10))),
//                     child: controller.isSubmitting.value
//                         ? const SizedBox(
//                             height: 20,
//                             width: 20,
//                             child: CircularProgressIndicator(
//                                 color: Colors.white, strokeWidth: 2))
//                         : Text('inv_save_journal'.tr,
//                             style: const TextStyle(
//                                 fontSize: 16, fontWeight: FontWeight.bold)),
//                   )),
//               const SizedBox(height: 24),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // --- FORM MUTASI ANTAR GUDANG (TRANSFER) ---
//   void _showTransferForm(BuildContext context, InventoryController controller) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     final sheetBg = isDark ? const Color(0xFF1E293B) : Colors.white;
//     final textPrimary =
//         isDark ? const Color(0xFFF8FAFC) : const Color(0xFF1E293B);

//     String? fromWarehouseId, toWarehouseId, selectedProductSku;
//     final qtyController = TextEditingController();
//     final notesController = TextEditingController();

//     Get.bottomSheet(
//       isScrollControlled: true,
//       backgroundColor: sheetBg,
//       shape: const RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
//       Padding(
//         padding: EdgeInsets.only(
//             bottom: MediaQuery.of(context).viewInsets.bottom,
//             left: 20,
//             right: 20,
//             top: 20),
//         child: SingleChildScrollView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               Row(
//                 children: [
//                   Icon(Icons.repeat,
//                       color:
//                           isDark ? Colors.blue.shade300 : Colors.blue.shade600),
//                   const SizedBox(width: 8),
//                   Text('inv_transfer_form_title'.tr,
//                       style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: textPrimary)),
//                 ],
//               ),
//               const SizedBox(height: 16),
//               DropdownButtonFormField<String>(
//                 dropdownColor: sheetBg,
//                 decoration: InputDecoration(
//                     labelText: 'inv_from_warehouse'.tr,
//                     border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                     contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 16, vertical: 12),
//                     fillColor: isDark
//                         ? Colors.red.shade900.withOpacity(0.25)
//                         : Colors.red.shade50,
//                     filled: true),
//                 items: controller.warehouses
//                     .map((wh) => DropdownMenuItem<String>(
//                         value: wh.id.toString(),
//                         child: Text('[${wh.code}] ${wh.name}',
//                             style: const TextStyle(fontSize: 14))))
//                     .toList(),
//                 onChanged: (val) => fromWarehouseId = val,
//               ),
//               const SizedBox(height: 12),
//               DropdownButtonFormField<String>(
//                 dropdownColor: sheetBg,
//                 decoration: InputDecoration(
//                     labelText: 'inv_to_warehouse'.tr,
//                     border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                     contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 16, vertical: 12),
//                     fillColor: isDark
//                         ? Colors.green.shade900.withOpacity(0.25)
//                         : Colors.green.shade50,
//                     filled: true),
//                 items: controller.warehouses
//                     .map((wh) => DropdownMenuItem<String>(
//                         value: wh.id.toString(),
//                         child: Text('[${wh.code}] ${wh.name}',
//                             style: const TextStyle(fontSize: 14))))
//                     .toList(),
//                 onChanged: (val) => toWarehouseId = val,
//               ),
//               const SizedBox(height: 12),
//               Row(
//                 children: [
//                   Expanded(
//                     flex: 2,
//                     child: DropdownButtonFormField<String>(
//                       dropdownColor: sheetBg,
//                       decoration: InputDecoration(
//                           labelText: 'inv_select_product'.tr,
//                           border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10)),
//                           contentPadding: const EdgeInsets.symmetric(
//                               horizontal: 16, vertical: 12)),
//                       isExpanded: true,
//                       items: controller.products
//                           .map((p) => DropdownMenuItem<String>(
//                               value: p.sku,
//                               child: Text('[${p.sku}] ${p.name}',
//                                   style: const TextStyle(fontSize: 14))))
//                           .toList(),
//                       onChanged: (val) => selectedProductSku = val,
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     flex: 1,
//                     child: TextField(
//                         controller: qtyController,
//                         keyboardType: TextInputType.number,
//                         decoration: InputDecoration(
//                             labelText: 'inv_amount_qty'.tr,
//                             border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(10)),
//                             contentPadding: const EdgeInsets.symmetric(
//                                 horizontal: 16, vertical: 12))),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 12),
//               TextField(
//                   controller: notesController,
//                   maxLines: 2,
//                   decoration: InputDecoration(
//                       labelText: 'inv_transfer_notes'.tr,
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10)))),
//               const SizedBox(height: 24),
//               Obx(() => ElevatedButton(
//                     onPressed: controller.isSubmitting.value
//                         ? null
//                         : () {
//                             if (fromWarehouseId == null ||
//                                 toWarehouseId == null ||
//                                 selectedProductSku == null ||
//                                 qtyController.text.isEmpty) {
//                               Get.snackbar('validation_failed'.tr,
//                                   'inv_transfer_validation_msg'.tr,
//                                   backgroundColor: Colors.amber.shade100,
//                                   colorText: Colors.amber.shade900);
//                               return;
//                             }
//                             if (fromWarehouseId == toWarehouseId) {
//                               Get.snackbar('error_title'.tr,
//                                   'inv_same_warehouse_err'.tr,
//                                   backgroundColor: Colors.red.shade100,
//                                   colorText: Colors.red.shade900);
//                               return;
//                             }
//                             controller.submitTransfer(
//                                 fromWarehouseId: fromWarehouseId!,
//                                 toWarehouseId: toWarehouseId!,
//                                 productSku: selectedProductSku!,
//                                 quantity: qtyController.text.trim(),
//                                 notes: notesController.text.trim());
//                           },
//                     style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF2563EB),
//                         foregroundColor: Colors.white,
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10))),
//                     child: controller.isSubmitting.value
//                         ? const SizedBox(
//                             height: 20,
//                             width: 20,
//                             child: CircularProgressIndicator(
//                                 color: Colors.white, strokeWidth: 2))
//                         : Text('inv_process_transfer'.tr,
//                             style: const TextStyle(
//                                 fontSize: 16, fontWeight: FontWeight.bold)),
//                   )),
//               const SizedBox(height: 24),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// lib/views/inventory/inventory_view.dart
import 'package:bmp_mobile/routes/app_pages.dart';
import 'package:bmp_mobile/services/idle_session_service.dart';
import 'package:bmp_mobile/services/language_service.dart';
import 'package:bmp_mobile/services/theme_service.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../controllers/inventory_controller.dart';
import '../../models/inventory.dart';

class InventoryView extends StatefulWidget {
  const InventoryView({super.key});

  @override
  State<InventoryView> createState() => _InventoryViewState();
}

class _InventoryViewState extends State<InventoryView>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late final InventoryController controller;
  late final LanguageService langService;
  late final ThemeService themeService;
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    controller = Get.put(InventoryController());
    langService = Get.find<LanguageService>();
    themeService = Get.find<ThemeService>();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  // Future<void> _logout() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.remove('auth_token');
  //   Get.offAllNamed(Routes.LOGIN);
  // }

  Future<void> _logout() async {
    IdleSessionService.to.logout(isIdle: false);
  }

  String _todayIso() => DateTime.now().toIso8601String().split('T').first;

  Future<void> _pickDate(
      BuildContext context, TextEditingController targetCtrl) async {
    final initial = DateTime.tryParse(targetCtrl.text) ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      targetCtrl.text = picked.toIso8601String().split('T').first;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC);
    final cardColor = isDark ? const Color(0xFF1E293B) : Colors.white;
    final borderColor = isDark ? const Color(0xFF334155) : Colors.grey.shade200;
    final textPrimary =
        isDark ? const Color(0xFFF8FAFC) : const Color(0xFF1E293B);
    final textSecondary =
        isDark ? const Color(0xFF94A3B8) : Colors.grey.shade600;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: Text(
          'inv_title'.tr,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        backgroundColor:
            isDark ? const Color(0xFF1E293B) : const Color(0xFF2563EB),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded, color: Colors.white),
            tooltip: 'inv_refresh'.tr,
            onPressed: () => controller.refreshAll(force: true),
          ),
          Obx(() => IconButton(
                icon: Icon(
                  themeService.isDarkMode.value
                      ? Icons.light_mode_rounded
                      : Icons.dark_mode_rounded,
                  color: Colors.white,
                ),
                tooltip:
                    themeService.isDarkMode.value ? 'Light Mode' : 'Dark Mode',
                onPressed: themeService.toggleTheme,
              )),
          Obx(() => TextButton(
                onPressed: langService.toggleLanguage,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    langService.isIndonesian ? 'ID' : 'EN',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              )),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            tooltip: 'logout'.tr,
            onPressed: () {
              Get.defaultDialog(
                title: 'logout_confirm_title'.tr,
                middleText: 'logout_confirm_msg'.tr,
                textCancel: 'cancel'.tr,
                textConfirm: 'yes_logout'.tr,
                confirmTextColor: Colors.white,
                buttonColor: Colors.red,
                onConfirm: _logout,
              );
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          labelStyle:
              const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          tabs: [
            Tab(text: 'inv_tab_all'.tr),
            Tab(text: 'inv_tab_stock_in'.tr),
            Tab(text: 'inv_tab_stock_out'.tr),
          ],
        ),
      ),
      body: Column(
        children: [
          // Banner Status Offline / Antrean Sinkronisasi
          Obx(() {
            final sync = controller.syncService;
            if (sync.isOnline.value && sync.pendingCount.value == 0) {
              return const SizedBox.shrink();
            }

            final bool online = sync.isOnline.value;
            return Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              color: online
                  ? (isDark
                      ? Colors.amber.shade900.withOpacity(0.3)
                      : Colors.amber.shade100)
                  : (isDark
                      ? Colors.red.shade900.withOpacity(0.3)
                      : Colors.red.shade100),
              child: Row(
                children: [
                  Icon(
                    online ? Icons.cloud_upload : Icons.wifi_off,
                    size: 18,
                    color: online
                        ? (isDark
                            ? Colors.amber.shade300
                            : Colors.amber.shade900)
                        : (isDark ? Colors.red.shade300 : Colors.red.shade900),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      !online
                          ? 'offline_mode_queue'
                              .trParams({'count': '${sync.pendingCount.value}'})
                          : 'pending_sync_msg'.trParams(
                              {'count': '${sync.pendingCount.value}'}),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: online
                            ? (isDark
                                ? Colors.amber.shade200
                                : Colors.amber.shade900)
                            : (isDark
                                ? Colors.red.shade200
                                : Colors.red.shade900),
                      ),
                    ),
                  ),
                  if (online && !sync.isSyncing.value)
                    TextButton(
                      onPressed: sync.syncPendingQueue,
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        minimumSize: const Size(50, 28),
                      ),
                      child: Text('sync'.tr,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  if (sync.isSyncing.value)
                    const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                ],
              ),
            );
          }),

          // Search Bar Real-Time 0ms
          Container(
            color: cardColor,
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
            child: Obx(() => TextField(
                  controller: _searchCtrl,
                  onChanged: (val) => controller.searchQuery.value = val,
                  style: TextStyle(color: textPrimary, fontSize: 14),
                  decoration: InputDecoration(
                    hintText: 'inv_search_hint'.tr,
                    hintStyle: TextStyle(fontSize: 13, color: textSecondary),
                    prefixIcon: Icon(Icons.search, color: textSecondary),
                    suffixIcon: controller.searchQuery.value.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close,
                                color: Colors.red, size: 18),
                            onPressed: () {
                              _searchCtrl.clear();
                              controller.searchQuery.value = '';
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: isDark
                        ? const Color(0xFF0F172A)
                        : const Color(0xFFF1F5F9),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                )),
          ),

          // 3 Tab Konten
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildListTab(
                  isDark: isDark,
                  cardColor: cardColor,
                  borderColor: borderColor,
                  textPrimary: textPrimary,
                  textSecondary: textSecondary,
                  loadingRx: controller.isLoading,
                  sourceRx: controller.adjustments,
                  emptyText: 'inv_empty_history'.tr,
                  onRefresh: () => controller.fetchAllData(force: true),
                ),
                _buildListTab(
                  isDark: isDark,
                  cardColor: cardColor,
                  borderColor: borderColor,
                  textPrimary: textPrimary,
                  textSecondary: textSecondary,
                  loadingRx: controller.isLoadingStockIn,
                  sourceRx: controller.stockIns,
                  emptyText: 'inv_empty_stock_in'.tr,
                  onRefresh: () => controller.fetchStockIns(force: true),
                ),
                _buildListTab(
                  isDark: isDark,
                  cardColor: cardColor,
                  borderColor: borderColor,
                  textPrimary: textPrimary,
                  textSecondary: textSecondary,
                  loadingRx: controller.isLoadingStockOut,
                  sourceRx: controller.stockOuts,
                  emptyText: 'inv_empty_stock_out'.tr,
                  onRefresh: () => controller.fetchStockOuts(force: true),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: _buildFab(context),
    );
  }

  Widget _buildFab(BuildContext context) {
    if (_tabController.index == 1) {
      return FloatingActionButton.extended(
        onPressed: () => _showStockInForm(context),
        backgroundColor: const Color(0xFF059669),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.arrow_downward_rounded),
        label: Text('inv_btn_stock_in'.tr,
            style: const TextStyle(fontWeight: FontWeight.bold)),
      );
    }
    if (_tabController.index == 2) {
      return FloatingActionButton.extended(
        onPressed: () => _showStockOutForm(context),
        backgroundColor: const Color(0xFFE11D48),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.arrow_upward_rounded),
        label: Text('inv_btn_stock_out'.tr,
            style: const TextStyle(fontWeight: FontWeight.bold)),
      );
    }
    return FloatingActionButton.extended(
      onPressed: () => _showActionPicker(context),
      backgroundColor: const Color(0xFF2563EB),
      foregroundColor: Colors.white,
      icon: const Icon(Icons.add),
      label: Text('inv_btn_action'.tr,
          style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }

  // ==================== SHARED LIST BUILDER (3 TABS) ====================
  Widget _buildListTab({
    required bool isDark,
    required Color cardColor,
    required Color borderColor,
    required Color textPrimary,
    required Color textSecondary,
    required RxBool loadingRx,
    required RxList<StockAdjustment> sourceRx,
    required String emptyText,
    required Future<void> Function() onRefresh,
  }) {
    return Obx(() {
      if (loadingRx.value && sourceRx.isEmpty) {
        return const Center(
            child: CircularProgressIndicator(color: Color(0xFF2563EB)));
      }

      final items = controller.filterList(sourceRx);
      if (items.isEmpty) {
        return RefreshIndicator(
          onRefresh: onRefresh,
          child: ListView(
            children: [
              SizedBox(height: MediaQuery.of(context).size.height * 0.22),
              Icon(Icons.archive_outlined,
                  size: 64,
                  color:
                      isDark ? const Color(0xFF475569) : Colors.grey.shade400),
              const SizedBox(height: 14),
              Center(
                child: Text(
                  controller.searchQuery.value.isNotEmpty
                      ? 'inv_empty_filtered'.tr
                      : emptyText,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: textSecondary, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
        );
      }

      return RefreshIndicator(
        onRefresh: onRefresh,
        color: const Color(0xFF2563EB),
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 90),
          itemCount: items.length,
          itemBuilder: (context, index) {
            return _buildAdjustmentCard(
              adj: items[index],
              isDark: isDark,
              cardColor: cardColor,
              borderColor: borderColor,
              textPrimary: textPrimary,
              textSecondary: textSecondary,
            );
          },
        ),
      );
    });
  }

  Widget _buildAdjustmentCard({
    required StockAdjustment adj,
    required bool isDark,
    required Color cardColor,
    required Color borderColor,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    final Color badgeBg;
    final Color badgeFg;
    final IconData badgeIcon;
    final String badgeText;

    if (adj.isTransfer) {
      badgeBg =
          isDark ? Colors.blue.shade900.withOpacity(0.4) : Colors.blue.shade50;
      badgeFg = isDark ? Colors.blue.shade300 : Colors.blue.shade700;
      badgeIcon = Icons.repeat_rounded;
      badgeText = 'inv_badge_transfer'.tr;
    } else if (adj.isAdd) {
      badgeBg = isDark
          ? Colors.green.shade900.withOpacity(0.4)
          : Colors.green.shade50;
      badgeFg = isDark ? Colors.green.shade300 : Colors.green.shade700;
      badgeIcon = Icons.arrow_downward_rounded;
      badgeText = 'inv_badge_add'.tr;
    } else {
      badgeBg =
          isDark ? Colors.red.shade900.withOpacity(0.4) : Colors.red.shade50;
      badgeFg = isDark ? Colors.red.shade300 : Colors.red.shade700;
      badgeIcon = Icons.arrow_upward_rounded;
      badgeText = 'inv_badge_sub'.tr;
    }

    return Card(
      elevation: 0,
      color: cardColor,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: adj.isPendingSync
              ? Colors.amber.shade400
              : (adj.isWaitingApproval ? Colors.orange.shade400 : borderColor),
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row 1: Badge Tipe + Status + Tanggal
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: badgeBg,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(badgeIcon, size: 13, color: badgeFg),
                            const SizedBox(width: 4),
                            Text(
                              badgeText,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: badgeFg,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (adj.isPendingSync)
                        _statusChip(
                          label: 'waiting_sync'.tr,
                          bg: isDark
                              ? Colors.amber.shade900.withOpacity(0.5)
                              : Colors.amber.shade100,
                          fg: isDark
                              ? Colors.amber.shade200
                              : Colors.amber.shade900,
                        )
                      else if (adj.isWaitingApproval)
                        _statusChip(
                          label: 'inv_status_waiting_boss'.tr,
                          bg: isDark
                              ? Colors.orange.shade900.withOpacity(0.45)
                              : Colors.orange.shade100,
                          fg: isDark
                              ? Colors.orange.shade200
                              : Colors.orange.shade900,
                        )
                      else
                        _statusChip(
                          label: 'inv_status_approved'.tr,
                          bg: isDark
                              ? Colors.teal.shade900.withOpacity(0.4)
                              : Colors.teal.shade50,
                          fg: isDark
                              ? Colors.teal.shade300
                              : Colors.teal.shade700,
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  adj.date,
                  style: TextStyle(
                    fontSize: 11,
                    color: textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Row 2: Produk & Gudang
            Text(
              '[${adj.productSku}] ${adj.productName}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: textPrimary,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              'inv_location'.trParams({'name': adj.warehouseName}),
              style: TextStyle(
                fontSize: 12,
                color: isDark ? Colors.indigo.shade300 : Colors.indigo.shade700,
                fontWeight: FontWeight.w600,
              ),
            ),

            Divider(height: 20, color: borderColor),

            // Row 3: Alasan/Catatan + Qty + Nilai
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        adj.reason,
                        style: TextStyle(
                          fontSize: 12,
                          fontStyle: FontStyle.italic,
                          color: textSecondary,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (adj.totalValue > 0) ...[
                        const SizedBox(height: 4),
                        Text(
                          '${'inv_total_value'.tr}: ${controller.formatRupiah(adj.totalValue)}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: textPrimary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  '${adj.isAdd ? '+' : '-'}${adj.quantity} ${adj.productUnit}',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                    color: adj.isTransfer
                        ? (isDark ? Colors.blue.shade300 : Colors.blue.shade700)
                        : (adj.isAdd
                            ? (isDark
                                ? Colors.green.shade400
                                : Colors.green.shade700)
                            : (isDark
                                ? Colors.red.shade400
                                : Colors.red.shade700)),
                  ),
                ),
              ],
            ),

            // Row 4: Tombol Bukti Foto / Surat Jalan & Tombol Approve (jika Menunggu Approval)
            if ((adj.evidencePhotoUrl != null &&
                    adj.evidencePhotoUrl!.isNotEmpty) ||
                (adj.isWaitingApproval &&
                    controller.canApprove.value &&
                    adj.id > 0)) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  if (adj.evidencePhotoUrl != null &&
                      adj.evidencePhotoUrl!.isNotEmpty)
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () =>
                            _showEvidenceDialog(context, adj.evidencePhotoUrl!),
                        icon: const Icon(Icons.description_outlined, size: 16),
                        label: Text('inv_view_evidence'.tr,
                            style: const TextStyle(fontSize: 12)),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          side: BorderSide(color: borderColor),
                        ),
                      ),
                    ),
                  if (adj.evidencePhotoUrl != null &&
                      adj.evidencePhotoUrl!.isNotEmpty &&
                      adj.isWaitingApproval &&
                      controller.canApprove.value &&
                      adj.id > 0)
                    const SizedBox(width: 8),
                  if (adj.isWaitingApproval &&
                      controller.canApprove.value &&
                      adj.id > 0)
                    Expanded(
                      child: Obx(() => ElevatedButton.icon(
                            onPressed: controller.isSubmitting.value
                                ? null
                                : () => _confirmApprove(adj),
                            icon: const Icon(Icons.check_circle_outline,
                                size: 16),
                            label: Text('inv_approve_btn'.tr,
                                style: const TextStyle(
                                    fontSize: 12, fontWeight: FontWeight.bold)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF059669),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 8),
                            ),
                          )),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _statusChip({
    required String label,
    required Color bg,
    required Color fg,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: fg),
      ),
    );
  }

  void _confirmApprove(StockAdjustment adj) {
    Get.defaultDialog(
      title: 'inv_approve_confirm_title'.tr,
      middleText: 'inv_approve_confirm_msg'.trParams({
        'sku': adj.productSku,
        'qty': '${adj.quantity}',
      }),
      textCancel: 'cancel'.tr,
      textConfirm: 'inv_approve_btn'.tr,
      confirmTextColor: Colors.white,
      buttonColor: const Color(0xFF059669),
      onConfirm: () {
        Get.back();
        controller.approveAdjustment(adj.id);
      },
    );
  }

  void _showEvidenceDialog(BuildContext context, String url) {
    final lower = url.toLowerCase();
    final isImage = lower.endsWith('.jpg') ||
        lower.endsWith('.jpeg') ||
        lower.endsWith('.png') ||
        lower.endsWith('.webp');

    Get.dialog(
      AlertDialog(
        title: Text('inv_evidence_title'.tr,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        content: SizedBox(
          width: double.maxFinite,
          child: isImage
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    url,
                    fit: BoxFit.contain,
                    loadingBuilder: (_, child, progress) {
                      if (progress == null) return child;
                      return const SizedBox(
                        height: 180,
                        child: Center(child: CircularProgressIndicator()),
                      );
                    },
                    errorBuilder: (_, __, ___) =>
                        Text(url, style: const TextStyle(fontSize: 12)),
                  ),
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('inv_evidence_pdf_hint'.tr,
                        style: const TextStyle(fontSize: 12)),
                    const SizedBox(height: 8),
                    SelectableText(
                      url,
                      style: const TextStyle(
                          fontSize: 11,
                          fontFamily: 'monospace',
                          color: Colors.blue),
                    ),
                  ],
                ),
        ),
        actions: [
          TextButton.icon(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: url));
              Get.snackbar('inv_copied_title'.tr, 'inv_copied_msg'.tr);
            },
            icon: const Icon(Icons.copy, size: 16),
            label: Text('inv_copy_link'.tr),
          ),
          TextButton(
            onPressed: () => Get.back(),
            child: Text('close'.tr),
          ),
        ],
      ),
    );
  }

  // ==================== ACTION PICKER (4 AKSI PERSIS WEB) ====================
  void _showActionPicker(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sheetBg = isDark ? const Color(0xFF1E293B) : Colors.white;
    final textPrimary =
        isDark ? const Color(0xFFF8FAFC) : const Color(0xFF1E293B);
    final textSecondary =
        isDark ? const Color(0xFF94A3B8) : Colors.grey.shade600;
    final dividerColor = isDark ? const Color(0xFF334155) : null;

    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        decoration: BoxDecoration(
          color: sheetBg,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'inv_choose_action'.tr,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 14),
            _actionTile(
              icon: Icons.arrow_downward_rounded,
              color: Colors.green,
              isDark: isDark,
              title: 'inv_stock_in_title'.tr,
              subtitle: 'inv_stock_in_sub'.tr,
              textPrimary: textPrimary,
              textSecondary: textSecondary,
              onTap: () {
                Get.back();
                _showStockInForm(context);
              },
            ),
            Divider(color: dividerColor),
            _actionTile(
              icon: Icons.arrow_upward_rounded,
              color: Colors.red,
              isDark: isDark,
              title: 'inv_stock_out_title'.tr,
              subtitle: 'inv_stock_out_sub'.tr,
              textPrimary: textPrimary,
              textSecondary: textSecondary,
              onTap: () {
                Get.back();
                _showStockOutForm(context);
              },
            ),
            Divider(color: dividerColor),
            _actionTile(
              icon: Icons.fact_check_outlined,
              color: Colors.teal,
              isDark: isDark,
              title: 'inv_opname_title'.tr,
              subtitle: 'inv_opname_sub'.tr,
              textPrimary: textPrimary,
              textSecondary: textSecondary,
              onTap: () {
                Get.back();
                _showOpnameForm(context);
              },
            ),
            Divider(color: dividerColor),
            _actionTile(
              icon: Icons.repeat_rounded,
              color: Colors.blue,
              isDark: isDark,
              title: 'inv_transfer_title'.tr,
              subtitle: 'inv_transfer_sub'.tr,
              textPrimary: textPrimary,
              textSecondary: textSecondary,
              onTap: () {
                Get.back();
                _showTransferForm(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionTile({
    required IconData icon,
    required MaterialColor color,
    required bool isDark,
    required String title,
    required String subtitle,
    required Color textPrimary,
    required Color textSecondary,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isDark ? color.shade900.withOpacity(0.4) : color.shade50,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: isDark ? color.shade300 : color.shade600),
      ),
      title: Text(title,
          style: TextStyle(fontWeight: FontWeight.bold, color: textPrimary)),
      subtitle:
          Text(subtitle, style: TextStyle(fontSize: 12, color: textSecondary)),
      onTap: onTap,
    );
  }

  // ==================== FORM 1: BARANG MASUK (PERSIS StockInPage.tsx) ====================
  void _showStockInForm(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sheetBg = isDark ? const Color(0xFF1E293B) : Colors.white;
    final textPrimary =
        isDark ? const Color(0xFFF8FAFC) : const Color(0xFF1E293B);

    final dateCtrl = TextEditingController(text: _todayIso());
    final qtyCtrl = TextEditingController(text: '1');
    final priceCtrl = TextEditingController();
    final notesCtrl = TextEditingController();

    String? selectedSupplierId;
    String? selectedWarehouseId;
    String? selectedProductSku;
    String taxMode = 'include'; // 'include' | 'exclude'
    String? suratJalanPath;
    String? suratJalanName;

    Get.bottomSheet(
      isScrollControlled: true,
      backgroundColor: sheetBg,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      StatefulBuilder(
        builder: (ctx, setModalState) {
          final qty = int.tryParse(qtyCtrl.text.trim()) ?? 0;
          final price = double.tryParse(priceCtrl.text.trim()) ?? 0;
          double dpp = 0;
          double ppn = 0;
          double grandTotal = 0;
          if (taxMode == 'include') {
            grandTotal = price * qty;
            dpp = (price / 1.11) * qty;
            ppn = grandTotal - dpp;
          } else {
            dpp = price * qty;
            ppn = dpp * 0.11;
            grandTotal = dpp + ppn;
          }

          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(ctx).viewInsets.bottom + 18,
              left: 20,
              right: 20,
              top: 18,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.arrow_downward_rounded,
                          color: Color(0xFF059669)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'inv_stock_in_modal_title'.tr,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: dateCtrl,
                    readOnly: true,
                    onTap: () => _pickDate(ctx, dateCtrl),
                    decoration: InputDecoration(
                      labelText: 'inv_date_label'.tr,
                      suffixIcon: const Icon(Icons.calendar_today, size: 18),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    dropdownColor: sheetBg,
                    value: selectedSupplierId,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: 'inv_supplier_label'.tr,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    items: controller.suppliers
                        .map((s) => DropdownMenuItem<String>(
                              value: s.id.toString(),
                              child:
                                  Text(s.name, overflow: TextOverflow.ellipsis),
                            ))
                        .toList(),
                    onChanged: (v) =>
                        setModalState(() => selectedSupplierId = v),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    dropdownColor: sheetBg,
                    value: selectedWarehouseId,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: 'inv_dest_warehouse_label'.tr,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    items: controller.warehouses
                        .map((wh) => DropdownMenuItem<String>(
                              value: wh.id.toString(),
                              child: Text('[${wh.code}] ${wh.name}',
                                  overflow: TextOverflow.ellipsis),
                            ))
                        .toList(),
                    onChanged: (v) =>
                        setModalState(() => selectedWarehouseId = v),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    dropdownColor: sheetBg,
                    value: selectedProductSku,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: 'inv_select_product'.tr,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    items: controller.products
                        .map((p) => DropdownMenuItem<String>(
                              value: p.sku,
                              child: Text('[${p.sku}] ${p.name} (${p.unit})',
                                  overflow: TextOverflow.ellipsis),
                            ))
                        .toList(),
                    onChanged: (v) =>
                        setModalState(() => selectedProductSku = v),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: TextField(
                          controller: qtyCtrl,
                          keyboardType: TextInputType.number,
                          onChanged: (_) => setModalState(() {}),
                          decoration: InputDecoration(
                            labelText: 'inv_quantity'.tr,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 3,
                        child: TextField(
                          controller: priceCtrl,
                          keyboardType: TextInputType.number,
                          onChanged: (_) => setModalState(() {}),
                          decoration: InputDecoration(
                            labelText: 'inv_unit_price_label'.tr,
                            prefixText: 'Rp ',
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    dropdownColor: sheetBg,
                    value: taxMode,
                    decoration: InputDecoration(
                      labelText: 'inv_tax_mode_label'.tr,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    items: [
                      DropdownMenuItem(
                        value: 'include',
                        child: Text('inv_tax_include'.tr),
                      ),
                      DropdownMenuItem(
                        value: 'exclude',
                        child: Text('inv_tax_exclude'.tr),
                      ),
                    ],
                    onChanged: (v) =>
                        setModalState(() => taxMode = v ?? 'include'),
                  ),
                  const SizedBox(height: 12),

                  // Preview DPP, PPN 11%, Grand Total (persis Web)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF0F172A)
                          : const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isDark
                            ? const Color(0xFF334155)
                            : Colors.grey.shade300,
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _previewStat(
                            'inv_total_dpp'.tr,
                            controller.formatRupiah(dpp),
                            textPrimary,
                          ),
                        ),
                        Expanded(
                          child: _previewStat(
                            'inv_total_ppn'.tr,
                            controller.formatRupiah(ppn),
                            Colors.amber.shade700,
                          ),
                        ),
                        Expanded(
                          child: _previewStat(
                            'inv_grand_total'.tr,
                            controller.formatRupiah(grandTotal),
                            const Color(0xFF059669),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Upload Surat Jalan (Wajib — JPG/PNG/PDF max 2MB)
                  OutlinedButton.icon(
                    onPressed: () async {
                      final res = await FilePicker.platform.pickFiles(
                        type: FileType.custom,
                        allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf'],
                      );
                      if (res != null &&
                          res.files.single.path != null &&
                          ctx.mounted) {
                        setModalState(() {
                          suratJalanPath = res.files.single.path;
                          suratJalanName = res.files.single.name;
                        });
                      }
                    },
                    icon: const Icon(Icons.upload_file_rounded, size: 18),
                    label: Text(
                      suratJalanName ?? 'inv_upload_sj_btn'.tr,
                      overflow: TextOverflow.ellipsis,
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: notesCtrl,
                    maxLines: 2,
                    decoration: InputDecoration(
                      labelText: 'inv_notes_optional'.tr,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Obx(() => ElevatedButton(
                        onPressed: controller.isSubmitting.value
                            ? null
                            : () {
                                final parsedQty =
                                    int.tryParse(qtyCtrl.text.trim()) ?? 0;
                                final parsedPrice =
                                    double.tryParse(priceCtrl.text.trim()) ??
                                        -1;
                                if (selectedSupplierId == null ||
                                    selectedWarehouseId == null ||
                                    selectedProductSku == null ||
                                    parsedQty < 1 ||
                                    parsedPrice < 0) {
                                  Get.snackbar(
                                    'validation_failed'.tr,
                                    'inv_stock_in_validation'.tr,
                                    backgroundColor: Colors.amber.shade100,
                                    colorText: Colors.amber.shade900,
                                  );
                                  return;
                                }
                                if (suratJalanPath == null ||
                                    suratJalanPath!.isEmpty) {
                                  Get.snackbar(
                                    'validation_failed'.tr,
                                    'inv_err_sj_required'.tr,
                                    backgroundColor: Colors.amber.shade100,
                                    colorText: Colors.amber.shade900,
                                  );
                                  return;
                                }
                                controller.submitStockIn(
                                  date: dateCtrl.text.trim(),
                                  contactId: selectedSupplierId!,
                                  warehouseId: selectedWarehouseId!,
                                  productSku: selectedProductSku!,
                                  quantity: parsedQty,
                                  price: parsedPrice,
                                  taxMode: taxMode,
                                  suratJalanPath: suratJalanPath!,
                                  notes: notesCtrl.text.trim(),
                                );
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF059669),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        child: controller.isSubmitting.value
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                    color: Colors.white, strokeWidth: 2),
                              )
                            : Text(
                                'inv_save_stock_in'.tr,
                                style: const TextStyle(
                                    fontSize: 15, fontWeight: FontWeight.bold),
                              ),
                      )),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _previewStat(String label, String value, Color valueColor) {
    return Column(
      children: [
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
              fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          textAlign: TextAlign.center,
          style: TextStyle(
              fontSize: 11, fontWeight: FontWeight.w900, color: valueColor),
        ),
      ],
    );
  }

  // ==================== FORM 2: BARANG KELUAR (PERSIS StockOutPage.tsx) ====================
  void _showStockOutForm(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sheetBg = isDark ? const Color(0xFF1E293B) : Colors.white;
    final textPrimary =
        isDark ? const Color(0xFFF8FAFC) : const Color(0xFF1E293B);

    final dateCtrl = TextEditingController(text: _todayIso());
    final qtyCtrl = TextEditingController(text: '1');
    final reasonCtrl = TextEditingController();

    String purpose = 'Produksi';
    String? selectedWarehouseId;
    String? selectedProductSku;
    CurrentStockInfo stockInfo = CurrentStockInfo();
    bool checkingStock = false;

    Get.bottomSheet(
      isScrollControlled: true,
      backgroundColor: sheetBg,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      StatefulBuilder(
        builder: (ctx, setModalState) {
          Future<void> refreshStockInfo() async {
            if (selectedWarehouseId == null || selectedProductSku == null) {
              setModalState(() => stockInfo = CurrentStockInfo());
              return;
            }
            setModalState(() => checkingStock = true);
            final info = await controller.fetchCurrentStock(
              warehouseId: selectedWarehouseId!,
              productSku: selectedProductSku!,
            );
            if (!ctx.mounted) return;
            setModalState(() {
              stockInfo = info;
              checkingStock = false;
            });
          }

          final qty = int.tryParse(qtyCtrl.text.trim()) ?? 0;
          final estimatedValue = qty * stockInfo.hpp;
          final needsApproval = estimatedValue > 1000000;

          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(ctx).viewInsets.bottom + 18,
              left: 20,
              right: 20,
              top: 18,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.arrow_upward_rounded,
                          color: Color(0xFFE11D48)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'inv_stock_out_modal_title'.tr,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: dateCtrl,
                          readOnly: true,
                          onTap: () => _pickDate(ctx, dateCtrl),
                          decoration: InputDecoration(
                            labelText: 'inv_date_label'.tr,
                            suffixIcon:
                                const Icon(Icons.calendar_today, size: 17),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          dropdownColor: sheetBg,
                          value: purpose,
                          decoration: InputDecoration(
                            labelText: 'inv_purpose_label'.tr,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                          items: [
                            DropdownMenuItem(
                              value: 'Produksi',
                              child: Text('inv_purpose_production'.tr),
                            ),
                            DropdownMenuItem(
                              value: 'Penjualan',
                              child: Text('inv_purpose_sales'.tr),
                            ),
                            DropdownMenuItem(
                              value: 'Rusak',
                              child: Text('inv_purpose_damaged'.tr),
                            ),
                          ],
                          onChanged: (v) =>
                              setModalState(() => purpose = v ?? 'Produksi'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    dropdownColor: sheetBg,
                    value: selectedWarehouseId,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: 'inv_origin_warehouse_label'.tr,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    items: controller.warehouses
                        .map((wh) => DropdownMenuItem<String>(
                              value: wh.id.toString(),
                              child: Text('[${wh.code}] ${wh.name}',
                                  overflow: TextOverflow.ellipsis),
                            ))
                        .toList(),
                    onChanged: (v) {
                      selectedWarehouseId = v;
                      refreshStockInfo();
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    dropdownColor: sheetBg,
                    value: selectedProductSku,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: 'inv_select_product'.tr,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    items: controller.products
                        .map((p) => DropdownMenuItem<String>(
                              value: p.sku,
                              child: Text('[${p.sku}] ${p.name}',
                                  overflow: TextOverflow.ellipsis),
                            ))
                        .toList(),
                    onChanged: (v) {
                      selectedProductSku = v;
                      refreshStockInfo();
                    },
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: TextField(
                          controller: qtyCtrl,
                          keyboardType: TextInputType.number,
                          onChanged: (_) => setModalState(() {}),
                          decoration: InputDecoration(
                            labelText: 'inv_quantity'.tr,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 3,
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color(0xFF0F172A)
                                : const Color(0xFFF8FAFC),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isDark
                                  ? const Color(0xFF334155)
                                  : Colors.grey.shade300,
                            ),
                          ),
                          child: checkingStock
                              ? const Center(
                                  child: SizedBox(
                                    height: 18,
                                    width: 18,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2),
                                  ),
                                )
                              : Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${'inv_remaining_stock'.tr} ${stockInfo.stock} ${stockInfo.unit}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: textPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${'inv_estimated_hpp'.tr} ${controller.formatRupiah(estimatedValue)}',
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: Colors.grey,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ],
                  ),
                  if (needsApproval) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.amber.shade900.withOpacity(0.3)
                            : Colors.amber.shade50,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.amber.shade600),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.warning_amber_rounded,
                              size: 18, color: Colors.amber.shade700),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'inv_approval_warning'.tr,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: isDark
                                    ? Colors.amber.shade200
                                    : Colors.amber.shade900,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  TextField(
                    controller: reasonCtrl,
                    maxLines: 2,
                    decoration: InputDecoration(
                      labelText: 'inv_stock_out_reason_label'.tr,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Obx(() => ElevatedButton(
                        onPressed: controller.isSubmitting.value
                            ? null
                            : () {
                                final parsedQty =
                                    int.tryParse(qtyCtrl.text.trim()) ?? 0;
                                if (selectedWarehouseId == null ||
                                    selectedProductSku == null ||
                                    parsedQty < 1 ||
                                    reasonCtrl.text.trim().isEmpty) {
                                  Get.snackbar(
                                    'validation_failed'.tr,
                                    'inv_stock_out_validation'.tr,
                                    backgroundColor: Colors.amber.shade100,
                                    colorText: Colors.amber.shade900,
                                  );
                                  return;
                                }
                                controller.submitStockOut(
                                  date: dateCtrl.text.trim(),
                                  warehouseId: selectedWarehouseId!,
                                  productSku: selectedProductSku!,
                                  quantity: parsedQty,
                                  purpose: purpose,
                                  reason: reasonCtrl.text.trim(),
                                );
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE11D48),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        child: controller.isSubmitting.value
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                    color: Colors.white, strokeWidth: 2),
                              )
                            : Text(
                                'inv_save_stock_out'.tr,
                                style: const TextStyle(
                                    fontSize: 15, fontWeight: FontWeight.bold),
                              ),
                      )),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ==================== FORM 3: STOCK OPNAME (PERSIS WEB — FISIK VS SISTEM + FOTO S3) ====================
  void _showOpnameForm(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sheetBg = isDark ? const Color(0xFF1E293B) : Colors.white;
    final textPrimary =
        isDark ? const Color(0xFFF8FAFC) : const Color(0xFF1E293B);

    final dateCtrl = TextEditingController(text: _todayIso());
    final physicalCtrl = TextEditingController();
    final reasonCtrl = TextEditingController();

    String? selectedWarehouseId;
    String? selectedProductSku;
    CurrentStockInfo stockInfo = CurrentStockInfo();
    bool checkingStock = false;
    String? evidencePath;
    String? evidenceName;

    Get.bottomSheet(
      isScrollControlled: true,
      backgroundColor: sheetBg,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      StatefulBuilder(
        builder: (ctx, setModalState) {
          Future<void> refreshSystemStock() async {
            if (selectedWarehouseId == null || selectedProductSku == null) {
              setModalState(() => stockInfo = CurrentStockInfo());
              return;
            }
            setModalState(() => checkingStock = true);
            final info = await controller.fetchCurrentStock(
              warehouseId: selectedWarehouseId!,
              productSku: selectedProductSku!,
            );
            if (!ctx.mounted) return;
            setModalState(() {
              stockInfo = info;
              if (physicalCtrl.text.isEmpty) {
                physicalCtrl.text = info.stock.toString();
              }
              checkingStock = false;
            });
          }

          final hasPhysicalInput = physicalCtrl.text.trim().isNotEmpty;
          final physicalQty = int.tryParse(physicalCtrl.text.trim()) ?? 0;
          final diff = hasPhysicalInput ? (physicalQty - stockInfo.stock) : 0;

          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(ctx).viewInsets.bottom + 18,
              left: 20,
              right: 20,
              top: 18,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.fact_check_outlined,
                          color: Color(0xFF0D9488)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'inv_adj_form_title'.tr,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: dateCtrl,
                    readOnly: true,
                    onTap: () => _pickDate(ctx, dateCtrl),
                    decoration: InputDecoration(
                      labelText: 'inv_date_label'.tr,
                      suffixIcon: const Icon(Icons.calendar_today, size: 18),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    dropdownColor: sheetBg,
                    value: selectedWarehouseId,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: 'inv_warehouse_loc'.tr,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    items: controller.warehouses
                        .map((wh) => DropdownMenuItem<String>(
                              value: wh.id.toString(),
                              child: Text('[${wh.code}] ${wh.name}',
                                  overflow: TextOverflow.ellipsis),
                            ))
                        .toList(),
                    onChanged: (v) {
                      selectedWarehouseId = v;
                      physicalCtrl.clear();
                      refreshSystemStock();
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    dropdownColor: sheetBg,
                    value: selectedProductSku,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: 'inv_select_product'.tr,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    items: controller.products
                        .map((p) => DropdownMenuItem<String>(
                              value: p.sku,
                              child: Text('[${p.sku}] ${p.name}',
                                  overflow: TextOverflow.ellipsis),
                            ))
                        .toList(),
                    onChanged: (v) {
                      selectedProductSku = v;
                      physicalCtrl.clear();
                      refreshSystemStock();
                    },
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color(0xFF0F172A)
                                : const Color(0xFFF1F5F9),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: checkingStock
                              ? const Center(
                                  child: SizedBox(
                                    height: 18,
                                    width: 18,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2),
                                  ),
                                )
                              : Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('inv_system_stock'.tr,
                                        style: const TextStyle(
                                            fontSize: 11, color: Colors.grey)),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${stockInfo.stock} ${stockInfo.unit}',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w900,
                                        color: textPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: physicalCtrl,
                          keyboardType: TextInputType.number,
                          onChanged: (_) => setModalState(() {}),
                          decoration: InputDecoration(
                            labelText: 'inv_physical_stock'.tr,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (selectedWarehouseId != null &&
                      selectedProductSku != null &&
                      hasPhysicalInput) ...[
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: diff == 0
                            ? Colors.grey.withOpacity(0.15)
                            : (diff > 0
                                ? Colors.green.withOpacity(0.15)
                                : Colors.red.withOpacity(0.15)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('inv_diff_label'.tr,
                              style: const TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.bold)),
                          Text(
                            diff == 0
                                ? '0 (${'inv_diff_match'.tr})'
                                : '${diff > 0 ? '+' : ''}$diff ${stockInfo.unit}',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w900,
                              color: diff == 0
                                  ? textPrimary
                                  : (diff > 0
                                      ? Colors.green.shade700
                                      : Colors.red.shade700),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  TextField(
                    controller: reasonCtrl,
                    maxLines: 2,
                    decoration: InputDecoration(
                      labelText: 'inv_adj_reason'.tr,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () async {
                      final res = await FilePicker.platform.pickFiles(
                        type: FileType.custom,
                        allowedExtensions: ['jpg', 'jpeg', 'png', 'webp'],
                      );
                      if (res != null &&
                          res.files.single.path != null &&
                          ctx.mounted) {
                        setModalState(() {
                          evidencePath = res.files.single.path;
                          evidenceName = res.files.single.name;
                        });
                      }
                    },
                    icon: const Icon(Icons.camera_alt_outlined, size: 18),
                    label: Text(
                      evidenceName ?? 'inv_upload_opname_photo'.tr,
                      overflow: TextOverflow.ellipsis,
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Obx(() => ElevatedButton(
                        onPressed: controller.isSubmitting.value
                            ? null
                            : () {
                                if (selectedWarehouseId == null ||
                                    selectedProductSku == null ||
                                    physicalCtrl.text.trim().isEmpty) {
                                  Get.snackbar(
                                    'validation_failed'.tr,
                                    'inv_adj_validation_msg'.tr,
                                    backgroundColor: Colors.amber.shade100,
                                    colorText: Colors.amber.shade900,
                                  );
                                  return;
                                }
                                final parsedPhys =
                                    int.tryParse(physicalCtrl.text.trim()) ??
                                        -1;
                                if (parsedPhys < 0) return;

                                if (parsedPhys != stockInfo.stock) {
                                  if (reasonCtrl.text.trim().isEmpty) {
                                    Get.snackbar(
                                      'validation_failed'.tr,
                                      'inv_err_opname_reason'.tr,
                                      backgroundColor: Colors.amber.shade100,
                                      colorText: Colors.amber.shade900,
                                    );
                                    return;
                                  }
                                  if (evidencePath == null ||
                                      evidencePath!.isEmpty) {
                                    Get.snackbar(
                                      'validation_failed'.tr,
                                      'inv_err_opname_photo'.tr,
                                      backgroundColor: Colors.amber.shade100,
                                      colorText: Colors.amber.shade900,
                                    );
                                    return;
                                  }
                                }

                                controller.submitOpname(
                                  date: dateCtrl.text.trim(),
                                  warehouseId: selectedWarehouseId!,
                                  productSku: selectedProductSku!,
                                  physicalStock: parsedPhys,
                                  reason: reasonCtrl.text.trim(),
                                  evidencePhotoPath: evidencePath,
                                );
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0D9488),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        child: controller.isSubmitting.value
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                    color: Colors.white, strokeWidth: 2),
                              )
                            : Text(
                                'inv_save_journal'.tr,
                                style: const TextStyle(
                                    fontSize: 15, fontWeight: FontWeight.bold),
                              ),
                      )),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ==================== FORM 4: MUTASI ANTAR GUDANG (TRANSFER) ====================
  void _showTransferForm(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sheetBg = isDark ? const Color(0xFF1E293B) : Colors.white;
    final textPrimary =
        isDark ? const Color(0xFFF8FAFC) : const Color(0xFF1E293B);

    final dateCtrl = TextEditingController(text: _todayIso());
    final qtyCtrl = TextEditingController(text: '1');
    final notesCtrl = TextEditingController();

    String? fromWarehouseId;
    String? toWarehouseId;
    String? selectedProductSku;
    CurrentStockInfo originStock = CurrentStockInfo();
    bool checkingStock = false;

    Get.bottomSheet(
      isScrollControlled: true,
      backgroundColor: sheetBg,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      StatefulBuilder(
        builder: (ctx, setModalState) {
          Future<void> refreshOriginStock() async {
            if (fromWarehouseId == null || selectedProductSku == null) {
              setModalState(() => originStock = CurrentStockInfo());
              return;
            }
            setModalState(() => checkingStock = true);
            final info = await controller.fetchCurrentStock(
              warehouseId: fromWarehouseId!,
              productSku: selectedProductSku!,
            );
            if (!ctx.mounted) return;
            setModalState(() {
              originStock = info;
              checkingStock = false;
            });
          }

          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(ctx).viewInsets.bottom + 18,
              left: 20,
              right: 20,
              top: 18,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Icon(Icons.repeat_rounded,
                          color: isDark
                              ? Colors.blue.shade300
                              : Colors.blue.shade600),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'inv_transfer_form_title'.tr,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: dateCtrl,
                    readOnly: true,
                    onTap: () => _pickDate(ctx, dateCtrl),
                    decoration: InputDecoration(
                      labelText: 'inv_date_label'.tr,
                      suffixIcon: const Icon(Icons.calendar_today, size: 18),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    dropdownColor: sheetBg,
                    value: fromWarehouseId,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: 'inv_from_warehouse'.tr,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                      fillColor: isDark
                          ? Colors.red.shade900.withOpacity(0.22)
                          : Colors.red.shade50,
                      filled: true,
                    ),
                    items: controller.warehouses
                        .map((wh) => DropdownMenuItem<String>(
                              value: wh.id.toString(),
                              child: Text('[${wh.code}] ${wh.name}',
                                  overflow: TextOverflow.ellipsis),
                            ))
                        .toList(),
                    onChanged: (v) {
                      fromWarehouseId = v;
                      refreshOriginStock();
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    dropdownColor: sheetBg,
                    value: toWarehouseId,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: 'inv_to_warehouse'.tr,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                      fillColor: isDark
                          ? Colors.green.shade900.withOpacity(0.22)
                          : Colors.green.shade50,
                      filled: true,
                    ),
                    items: controller.warehouses
                        .map((wh) => DropdownMenuItem<String>(
                              value: wh.id.toString(),
                              child: Text('[${wh.code}] ${wh.name}',
                                  overflow: TextOverflow.ellipsis),
                            ))
                        .toList(),
                    onChanged: (v) => setModalState(() => toWarehouseId = v),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: DropdownButtonFormField<String>(
                          dropdownColor: sheetBg,
                          value: selectedProductSku,
                          isExpanded: true,
                          decoration: InputDecoration(
                            labelText: 'inv_select_product'.tr,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                          items: controller.products
                              .map((p) => DropdownMenuItem<String>(
                                    value: p.sku,
                                    child: Text('[${p.sku}] ${p.name}',
                                        overflow: TextOverflow.ellipsis),
                                  ))
                              .toList(),
                          onChanged: (v) {
                            selectedProductSku = v;
                            refreshOriginStock();
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 2,
                        child: TextField(
                          controller: qtyCtrl,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'inv_amount_qty'.tr,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (fromWarehouseId != null &&
                      selectedProductSku != null) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        if (checkingStock)
                          const SizedBox(
                            height: 14,
                            width: 14,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        else
                          Text(
                            '${'inv_remaining_stock'.tr} ${originStock.stock} ${originStock.unit}',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: originStock.stock > 0
                                  ? Colors.teal
                                  : Colors.red,
                            ),
                          ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 12),
                  TextField(
                    controller: notesCtrl,
                    maxLines: 2,
                    decoration: InputDecoration(
                      labelText: 'inv_transfer_notes'.tr,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Obx(() => ElevatedButton(
                        onPressed: controller.isSubmitting.value
                            ? null
                            : () {
                                final parsedQty =
                                    int.tryParse(qtyCtrl.text.trim()) ?? 0;
                                if (fromWarehouseId == null ||
                                    toWarehouseId == null ||
                                    selectedProductSku == null ||
                                    parsedQty < 1) {
                                  Get.snackbar(
                                    'validation_failed'.tr,
                                    'inv_transfer_validation_msg'.tr,
                                    backgroundColor: Colors.amber.shade100,
                                    colorText: Colors.amber.shade900,
                                  );
                                  return;
                                }
                                if (fromWarehouseId == toWarehouseId) {
                                  Get.snackbar(
                                    'error_title'.tr,
                                    'inv_same_warehouse_err'.tr,
                                    backgroundColor: Colors.red.shade100,
                                    colorText: Colors.red.shade900,
                                  );
                                  return;
                                }
                                controller.submitTransfer(
                                  date: dateCtrl.text.trim(),
                                  fromWarehouseId: fromWarehouseId!,
                                  toWarehouseId: toWarehouseId!,
                                  productSku: selectedProductSku!,
                                  quantity: parsedQty,
                                  notes: notesCtrl.text.trim(),
                                );
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2563EB),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        child: controller.isSubmitting.value
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                    color: Colors.white, strokeWidth: 2),
                              )
                            : Text(
                                'inv_process_transfer'.tr,
                                style: const TextStyle(
                                    fontSize: 15, fontWeight: FontWeight.bold),
                              ),
                      )),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
