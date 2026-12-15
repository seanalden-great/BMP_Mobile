// // lib/views/sales/sales_management_view.dart
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../controllers/sale_controller.dart';

// class SalesManagementView extends StatefulWidget {
//   const SalesManagementView({super.key});

//   @override
//   State<SalesManagementView> createState() => _SalesManagementViewState();
// }

// class _SalesManagementViewState extends State<SalesManagementView>
//     with SingleTickerProviderStateMixin {
//   late final TabController _tabController;
//   late final SaleController controller;
//   final TextEditingController _searchCtrl = TextEditingController();

//   static const _statusOptions = [
//     '',
//     'Penawaran',
//     'Menunggu Persetujuan',
//     'Pesanan',
//     'Pengiriman',
//     'Dibayar Sebagian',
//     'Tagihan',
//     'Selesai',
//     'Diretur',
//     'Ditolak',
//   ];

//   @override
//   void initState() {
//     super.initState();
//     controller = Get.put(SaleController());
//     _tabController = TabController(length: 4, vsync: this);
//     _tabController.addListener(() {
//       if (mounted) setState(() {});
//     });
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     _searchCtrl.dispose();
//     super.dispose();
//   }

//   String _todayIso() => DateTime.now().toIso8601String().split('T').first;

//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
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
//         title: Text(
//           'sales_mgmt_title'.tr,
//           style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//         ),
//         backgroundColor:
//             isDark ? const Color(0xFF1E293B) : const Color(0xFF4F46E5),
//         foregroundColor: Colors.white,
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.refresh_rounded),
//             onPressed: () => controller.refreshAll(force: true),
//           ),
//         ],
//         bottom: TabBar(
//           controller: _tabController,
//           isScrollable: true,
//           indicatorColor: Colors.white,
//           indicatorWeight: 3,
//           labelColor: Colors.white,
//           unselectedLabelColor: Colors.white70,
//           labelStyle:
//               const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
//           tabs: [
//             Tab(text: 'sales_tab_orders'.tr),
//             Tab(text: 'sales_tab_invoices'.tr),
//             Tab(text: 'sales_tab_deliveries'.tr),
//             Tab(text: 'sales_tab_aging'.tr),
//           ],
//         ),
//       ),
//       body: TabBarView(
//         controller: _tabController,
//         children: [
//           _buildOrdersTab(
//               context, isDark, cardColor, borderColor, textPrimary, textSecondary),
//           _buildInvoicesTab(
//               context, isDark, cardColor, borderColor, textPrimary, textSecondary),
//           _buildDeliveriesTab(
//               context, isDark, cardColor, borderColor, textPrimary, textSecondary),
//           _buildAgingTab(
//               context, isDark, cardColor, borderColor, textPrimary, textSecondary),
//         ],
//       ),
//       floatingActionButton: _buildFab(context, isDark),
//     );
//   }

//   Widget? _buildFab(BuildContext context, bool isDark) {
//     if (_tabController.index == 0) {
//       return FloatingActionButton.extended(
//         onPressed: () => _showCreateSaleSheet(context, isDark),
//         backgroundColor: const Color(0xFF4F46E5),
//         foregroundColor: Colors.white,
//         icon: const Icon(Icons.add),
//         label: Text('sales_new_order'.tr,
//             style: const TextStyle(fontWeight: FontWeight.bold)),
//       );
//     }
//     if (_tabController.index == 2) {
//       return FloatingActionButton.extended(
//         onPressed: () => _showCreateDeliverySheet(context, isDark),
//         backgroundColor: const Color(0xFF0D9488),
//         foregroundColor: Colors.white,
//         icon: const Icon(Icons.local_shipping_rounded),
//         label: Text('sales_new_sj'.tr,
//             style: const TextStyle(fontWeight: FontWeight.bold)),
//       );
//     }
//     return null;
//   }

//   // ==================== TAB 1: PESANAN & PENAWARAN ====================
//   Widget _buildOrdersTab(
//     BuildContext context,
//     bool isDark,
//     Color cardColor,
//     Color borderColor,
//     Color textPrimary,
//     Color textSecondary,
//   ) {
//     return Column(
//       children: [
//         Container(
//           color: cardColor,
//           padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
//           child: Column(
//             children: [
//               TextField(
//                 controller: _searchCtrl,
//                 onChanged: (v) => controller.searchQuery.value = v,
//                 style: TextStyle(color: textPrimary, fontSize: 14),
//                 decoration: InputDecoration(
//                   hintText: 'sales_search_hint'.tr,
//                   hintStyle: TextStyle(fontSize: 13, color: textSecondary),
//                   prefixIcon: Icon(Icons.search, color: textSecondary),
//                   filled: true,
//                   fillColor: isDark
//                       ? const Color(0xFF0F172A)
//                       : const Color(0xFFF1F5F9),
//                   contentPadding: const EdgeInsets.symmetric(horizontal: 14),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12),
//                     borderSide: BorderSide.none,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 8),
//               SizedBox(
//                 height: 34,
//                 child: Obx(() {
//                   final active = controller.statusFilter.value;
//                   return ListView.separated(
//                     scrollDirection: Axis.horizontal,
//                     itemCount: _statusOptions.length,
//                     separatorBuilder: (_, __) => const SizedBox(width: 6),
//                     itemBuilder: (_, i) {
//                       final st = _statusOptions[i];
//                       final selected = active == st;
//                       return ChoiceChip(
//                         label: Text(
//                           st.isEmpty ? 'all'.tr : st,
//                           style: TextStyle(
//                             fontSize: 11,
//                             fontWeight: FontWeight.bold,
//                             color: selected ? Colors.white : textPrimary,
//                           ),
//                         ),
//                         selected: selected,
//                         selectedColor: const Color(0xFF4F46E5),
//                         backgroundColor: isDark
//                             ? const Color(0xFF0F172A)
//                             : Colors.grey.shade100,
//                         onSelected: (_) {
//                           controller.statusFilter.value = st;
//                           controller.fetchOrders();
//                         },
//                       );
//                     },
//                   );
//                 }),
//               ),
//             ],
//           ),
//         ),
//         Expanded(
//           child: Obx(() {
//             if (controller.isLoadingOrders.value && controller.sales.isEmpty) {
//               return const Center(child: CircularProgressIndicator());
//             }
//             final list = controller.filteredSales;
//             if (list.isEmpty) {
//               return Center(
//                 child: Text('sales_empty'.tr,
//                     style: TextStyle(color: textSecondary)),
//               );
//             }
//             return RefreshIndicator(
//               onRefresh: () => controller.fetchOrders(force: true),
//               child: ListView.builder(
//                 padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
//                 itemCount: list.length,
//                 itemBuilder: (_, i) {
//                   final s = list[i];
//                   final id = controller.toInt(s['id']);
//                   final status = (s['status'] ?? '').toString();
//                   final payStatus = (s['payment_status'] ?? '-').toString();
//                   final delStatus = (s['delivery_status'] ?? '-').toString();
//                   final custName =
//                       ((s['contact'] as Map?)?['name'] ?? '-').toString();
//                   final total = controller.toDouble(s['total']);
//                   final paid = controller.toDouble(s['paid_amount']);

//                   return Card(
//                     elevation: 0,
//                     color: cardColor,
//                     margin: const EdgeInsets.only(bottom: 12),
//                     shape: RoundedRectangleBorder(
//                       side: BorderSide(color: borderColor),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(14),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Expanded(
//                                 child: Text(
//                                   (s['reference_no'] ?? 'SO #$id').toString(),
//                                   style: const TextStyle(
//                                     fontFamily: 'monospace',
//                                     fontWeight: FontWeight.bold,
//                                     color: Color(0xFF4F46E5),
//                                     fontSize: 13,
//                                   ),
//                                 ),
//                               ),
//                               _statusPill(status, isDark),
//                             ],
//                           ),
//                           const SizedBox(height: 6),
//                           Text(
//                             custName,
//                             style: TextStyle(
//                               fontSize: 15,
//                               fontWeight: FontWeight.bold,
//                               color: textPrimary,
//                             ),
//                           ),
//                           const SizedBox(height: 4),
//                           Text(
//                             '${s['date'] ?? '-'}  •  $payStatus  •  $delStatus',
//                             style: TextStyle(fontSize: 11, color: textSecondary),
//                           ),
//                           Divider(height: 18, color: borderColor),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text('Total',
//                                       style: TextStyle(
//                                           fontSize: 11, color: textSecondary)),
//                                   Text(
//                                     controller.formatRupiah(total),
//                                     style: TextStyle(
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.w900,
//                                       color: textPrimary,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               if (paid > 0)
//                                 Column(
//                                   crossAxisAlignment: CrossAxisAlignment.end,
//                                   children: [
//                                     Text('Dibayar',
//                                         style: TextStyle(
//                                             fontSize: 11, color: textSecondary)),
//                                     Text(
//                                       controller.formatRupiah(paid),
//                                       style: TextStyle(
//                                         fontSize: 13,
//                                         fontWeight: FontWeight.bold,
//                                         color: isDark
//                                             ? Colors.green.shade300
//                                             : Colors.green.shade700,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                             ],
//                           ),
//                           if (status == 'Penawaran' ||
//                               status == 'Menunggu Persetujuan') ...[
//                             const SizedBox(height: 12),
//                             Row(
//                               children: [
//                                 if (status == 'Penawaran')
//                                   Expanded(
//                                     child: ElevatedButton.icon(
//                                       onPressed: () =>
//                                           controller.runOrderAction(id, 'convert'),
//                                       icon: const Icon(Icons.swap_horiz, size: 16),
//                                       label: const Text('Konversi ke SO'),
//                                       style: ElevatedButton.styleFrom(
//                                         backgroundColor: const Color(0xFF2563EB),
//                                         foregroundColor: Colors.white,
//                                       ),
//                                     ),
//                                   ),
//                                 if (status == 'Menunggu Persetujuan') ...[
//                                   Expanded(
//                                     child: ElevatedButton.icon(
//                                       onPressed: () =>
//                                           controller.runOrderAction(id, 'approve'),
//                                       icon: const Icon(Icons.check, size: 16),
//                                       label: const Text('Approve'),
//                                       style: ElevatedButton.styleFrom(
//                                         backgroundColor: Colors.green.shade600,
//                                         foregroundColor: Colors.white,
//                                       ),
//                                     ),
//                                   ),
//                                   const SizedBox(width: 8),
//                                   Expanded(
//                                     child: OutlinedButton.icon(
//                                       onPressed: () =>
//                                           controller.runOrderAction(id, 'reject'),
//                                       icon: const Icon(Icons.close,
//                                           size: 16, color: Colors.red),
//                                       label: const Text('Tolak',
//                                           style: TextStyle(color: Colors.red)),
//                                       style: OutlinedButton.styleFrom(
//                                         side: const BorderSide(color: Colors.red),
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ],
//                             ),
//                           ],
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             );
//           }),
//         ),
//       ],
//     );
//   }

//   // ==================== TAB 2: INVOICE & PEMBAYARAN ====================
//   Widget _buildInvoicesTab(
//     BuildContext context,
//     bool isDark,
//     Color cardColor,
//     Color borderColor,
//     Color textPrimary,
//     Color textSecondary,
//   ) {
//     return Column(
//       children: [
//         Container(
//           color: cardColor,
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//           child: Obx(() {
//             final mode = controller.invoiceFilter.value;
//             return Row(
//               children: [
//                 Expanded(
//                   child: ChoiceChip(
//                     label: Text(
//                       'Belum Lunas (${controller.unpaidInvoices.length})',
//                       style: TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.bold,
//                         color: mode == 'unpaid' ? Colors.white : textPrimary,
//                       ),
//                     ),
//                     selected: mode == 'unpaid',
//                     selectedColor: Colors.orange.shade600,
//                     onSelected: (_) => controller.invoiceFilter.value = 'unpaid',
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: ChoiceChip(
//                     label: Text(
//                       'Lunas (${controller.paidInvoices.length})',
//                       style: TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.bold,
//                         color: mode == 'paid' ? Colors.white : textPrimary,
//                       ),
//                     ),
//                     selected: mode == 'paid',
//                     selectedColor: Colors.green.shade600,
//                     onSelected: (_) => controller.invoiceFilter.value = 'paid',
//                   ),
//                 ),
//               ],
//             );
//           }),
//         ),
//         Expanded(
//           child: Obx(() {
//             if (controller.isLoadingInvoices.value &&
//                 controller.unpaidInvoices.isEmpty &&
//                 controller.paidInvoices.isEmpty) {
//               return const Center(child: CircularProgressIndicator());
//             }
//             final list = controller.invoiceFilter.value == 'unpaid'
//                 ? controller.unpaidInvoices
//                 : controller.paidInvoices;

//             if (list.isEmpty) {
//               return Center(
//                 child: Text('sales_invoices_empty'.tr,
//                     style: TextStyle(color: textSecondary)),
//               );
//             }

//             return RefreshIndicator(
//               onRefresh: () => controller.fetchInvoices(force: true),
//               child: ListView.builder(
//                 padding: const EdgeInsets.all(16),
//                 itemCount: list.length,
//                 itemBuilder: (_, i) {
//                   final inv = list[i];
//                   final id = controller.toInt(inv['id']);
//                   final total = controller.toDouble(inv['total']);
//                   final paid = controller.toDouble(inv['paid_amount']);
//                   final remaining = (total - paid).clamp(0.0, double.infinity);
//                   final custName =
//                       ((inv['contact'] as Map?)?['name'] ?? '-').toString();

//                   return Card(
//                     elevation: 0,
//                     color: cardColor,
//                     margin: const EdgeInsets.only(bottom: 12),
//                     shape: RoundedRectangleBorder(
//                       side: BorderSide(color: borderColor),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(14),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text(
//                                 (inv['reference_no'] ?? 'SO #$id').toString(),
//                                 style: const TextStyle(
//                                   fontFamily: 'monospace',
//                                   fontWeight: FontWeight.bold,
//                                   color: Color(0xFF4F46E5),
//                                 ),
//                               ),
//                               _statusPill(
//                                   (inv['delivery_status'] ?? '-').toString(),
//                                   isDark),
//                             ],
//                           ),
//                           const SizedBox(height: 6),
//                           Text(custName,
//                               style: TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 15,
//                                   color: textPrimary)),
//                           Text(
//                             'Jatuh Tempo: ${inv['due_date'] ?? '-'}',
//                             style: TextStyle(fontSize: 12, color: textSecondary),
//                           ),
//                           Divider(height: 18, color: borderColor),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text('Total Tagihan',
//                                       style: TextStyle(
//                                           fontSize: 11, color: textSecondary)),
//                                   Text(controller.formatRupiah(total),
//                                       style: TextStyle(
//                                           fontWeight: FontWeight.bold,
//                                           color: textPrimary)),
//                                 ],
//                               ),
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.end,
//                                 children: [
//                                   Text('Sisa Tagihan',
//                                       style: TextStyle(
//                                           fontSize: 11, color: textSecondary)),
//                                   Text(
//                                     controller.formatRupiah(remaining),
//                                     style: TextStyle(
//                                       fontWeight: FontWeight.w900,
//                                       fontSize: 14,
//                                       color: remaining > 0
//                                           ? Colors.red.shade500
//                                           : Colors.green.shade600,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                           if (remaining > 1) ...[
//                             const SizedBox(height: 12),
//                             SizedBox(
//                               width: double.infinity,
//                               child: ElevatedButton.icon(
//                                 onPressed: () => _showPaymentSheet(
//                                     context, isDark, inv, remaining),
//                                 icon: const Icon(Icons.payments_rounded, size: 17),
//                                 label: const Text('Catat Pembayaran (DP / Lunas)'),
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: Colors.green.shade600,
//                                   foregroundColor: Colors.white,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             );
//           }),
//         ),
//       ],
//     );
//   }

//   // ==================== TAB 3: SURAT JALAN ====================
//   Widget _buildDeliveriesTab(
//     BuildContext context,
//     bool isDark,
//     Color cardColor,
//     Color borderColor,
//     Color textPrimary,
//     Color textSecondary,
//   ) {
//     return Obx(() {
//       if (controller.isLoadingDeliveries.value &&
//           controller.deliveries.isEmpty) {
//         return const Center(child: CircularProgressIndicator());
//       }
//       if (controller.deliveries.isEmpty) {
//         return Center(
//           child: Text('sales_deliveries_empty'.tr,
//               style: TextStyle(color: textSecondary)),
//         );
//       }

//       return RefreshIndicator(
//         onRefresh: () => controller.fetchDeliveries(force: true),
//         child: ListView.builder(
//           padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
//           itemCount: controller.deliveries.length,
//           itemBuilder: (_, i) {
//             final d = controller.deliveries[i];
//             final id = controller.toInt(d['id']);
//             final status = (d['status'] ?? 'Terkirim').toString();
//             final custName =
//                 ((d['contact'] as Map?)?['name'] ?? '-').toString();
//             final items = (d['items'] is List) ? d['items'] as List : [];

//             return Card(
//               elevation: 0,
//               color: cardColor,
//               margin: const EdgeInsets.only(bottom: 12),
//               shape: RoundedRectangleBorder(
//                 side: BorderSide(color: borderColor),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(14),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           (d['sj_number'] ?? 'SJ #$id').toString(),
//                           style: const TextStyle(
//                             fontFamily: 'monospace',
//                             fontWeight: FontWeight.bold,
//                             color: Color(0xFF0D9488),
//                           ),
//                         ),
//                         _statusPill(status, isDark),
//                       ],
//                     ),
//                     const SizedBox(height: 6),
//                     Text(custName,
//                         style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 15,
//                             color: textPrimary)),
//                     Text(
//                       'Tgl Kirim: ${d['delivery_date'] ?? '-'}${(d['driver_info'] ?? '').toString().isNotEmpty ? ' • ${d['driver_info']}' : ''}',
//                       style: TextStyle(fontSize: 12, color: textSecondary),
//                     ),
//                     Divider(height: 18, color: borderColor),
//                     ...items.map((raw) {
//                       final it = raw as Map;
//                       final prod = it['product'] as Map?;
//                       final sale = it['sale'] as Map?;
//                       return Padding(
//                         padding: const EdgeInsets.only(bottom: 4),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Expanded(
//                               child: Text(
//                                 '• ${prod?['name'] ?? it['product_sku']} (${sale?['reference_no'] ?? '-'})',
//                                 style: TextStyle(
//                                     fontSize: 12, color: textPrimary),
//                               ),
//                             ),
//                             Text(
//                               '${it['quantity']} ${prod?['unit'] ?? 'Unit'}',
//                               style: const TextStyle(
//                                 fontSize: 12,
//                                 fontWeight: FontWeight.bold,
//                                 color: Color(0xFF0D9488),
//                               ),
//                             ),
//                           ],
//                         ),
//                       );
//                     }),
//                     if (status != 'Diretur') ...[
//                       const SizedBox(height: 10),
//                       SizedBox(
//                         width: double.infinity,
//                         child: OutlinedButton.icon(
//                           onPressed: () =>
//                               _showReturnDeliverySheet(context, isDark, d),
//                           icon: const Icon(Icons.undo_rounded,
//                               size: 16, color: Colors.red),
//                           label: const Text('Retur Surat Jalan',
//                               style: TextStyle(color: Colors.red)),
//                           style: OutlinedButton.styleFrom(
//                               side: const BorderSide(color: Colors.red)),
//                         ),
//                       ),
//                     ],
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       );
//     });
//   }

//   // ==================== TAB 4: AGING PIUTANG ====================
//   Widget _buildAgingTab(
//     BuildContext context,
//     bool isDark,
//     Color cardColor,
//     Color borderColor,
//     Color textPrimary,
//     Color textSecondary,
//   ) {
//     return Obx(() {
//       if (controller.isLoadingAging.value && controller.agingDetails.isEmpty) {
//         return const Center(child: CircularProgressIndicator());
//       }
//       final ag = controller.agingSummary;
//       final buckets = [
//         ('Belum Jatuh Tempo', ag['belum_jatuh_tempo'] ?? 0, Colors.green),
//         ('1 - 30 Hari', ag['1_30_hari'] ?? 0, Colors.amber),
//         ('31 - 60 Hari', ag['31_60_hari'] ?? 0, Colors.orange),
//         ('61 - 90 Hari', ag['61_90_hari'] ?? 0, Colors.deepOrange),
//         ('> 90 Hari', ag['lebih_90_hari'] ?? 0, Colors.red),
//       ];

//       return RefreshIndicator(
//         onRefresh: () => controller.fetchAging(force: true),
//         child: ListView(
//           padding: const EdgeInsets.all(16),
//           children: [
//             Container(
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color: cardColor,
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(color: borderColor),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text('Total Piutang Beredar',
//                       style: TextStyle(
//                           fontWeight: FontWeight.bold, color: textSecondary)),
//                   Text(
//                     controller.formatRupiah(controller.totalPiutang.value),
//                     style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w900,
//                       color: Color(0xFF4F46E5),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 12),
//             SizedBox(
//               height: 82,
//               child: ListView.separated(
//                 scrollDirection: Axis.horizontal,
//                 itemCount: buckets.length,
//                 separatorBuilder: (_, __) => const SizedBox(width: 8),
//                 itemBuilder: (_, i) {
//                   final b = buckets[i];
//                   return Container(
//                     width: 148,
//                     padding: const EdgeInsets.all(10),
//                     decoration: BoxDecoration(
//                       color: b.$3.withOpacity(isDark ? 0.18 : 0.1),
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(color: b.$3.withOpacity(0.4)),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Text(b.$1,
//                             style: TextStyle(
//                                 fontSize: 11,
//                                 fontWeight: FontWeight.bold,
//                                 color: b.$3)),
//                         const SizedBox(height: 4),
//                         Text(
//                           controller.formatRupiah(b.$2),
//                           style: TextStyle(
//                               fontSize: 13,
//                               fontWeight: FontWeight.w900,
//                               color: textPrimary),
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             ),
//             const SizedBox(height: 14),
//             if (controller.agingDetails.isEmpty)
//               Padding(
//                 padding: const EdgeInsets.only(top: 40),
//                 child: Center(
//                   child: Text('Semua piutang pelanggan telah lunas!',
//                       style: TextStyle(color: textSecondary)),
//                 ),
//               )
//             else
//               ...controller.agingDetails.map((row) {
//                 final overdue = controller.toInt(row['days_overdue']);
//                 final isSafe = row['category'] == 'belum_jatuh_tempo';
//                 return Card(
//                   elevation: 0,
//                   color: cardColor,
//                   margin: const EdgeInsets.only(bottom: 10),
//                   shape: RoundedRectangleBorder(
//                     side: BorderSide(color: borderColor),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: ListTile(
//                     title: Text(
//                       (row['customer'] ?? '-').toString(),
//                       style: TextStyle(
//                           fontWeight: FontWeight.bold, color: textPrimary),
//                     ),
//                     subtitle: Text(
//                       '${row['reference_no']} • JT: ${row['due_date']}',
//                       style: TextStyle(fontSize: 12, color: textSecondary),
//                     ),
//                     trailing: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       crossAxisAlignment: CrossAxisAlignment.end,
//                       children: [
//                         Text(
//                           controller.formatRupiah(
//                               controller.toDouble(row['total'])),
//                           style: TextStyle(
//                               fontWeight: FontWeight.w900, color: textPrimary),
//                         ),
//                         const SizedBox(height: 2),
//                         Text(
//                           isSafe ? 'Aman' : 'Telat $overdue hr',
//                           style: TextStyle(
//                             fontSize: 11,
//                             fontWeight: FontWeight.bold,
//                             color: isSafe ? Colors.green : Colors.red,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               }),
//           ],
//         ),
//       );
//     });
//   }

//   // ==================== BOTTOM SHEET: BUAT SO / QUOTATION ====================
//   void _showCreateSaleSheet(BuildContext context, bool isDark) {
//     final sheetBg = isDark ? const Color(0xFF1E293B) : Colors.white;
//     final dateCtrl = TextEditingController(text: _todayIso());
//     final dueCtrl = TextEditingController(text: _todayIso());
//     final notesCtrl = TextEditingController();
//     int? selectedCustomerId = controller.customers.isNotEmpty
//         ? controller.toInt(controller.customers.first['id'])
//         : null;
//     String docAction = 'so';

//     // final draftItems = [
//     //   if (controller.products.isNotEmpty)
//     //     {
//     //       'product_sku': controller.products.first['sku'],
//     //       'quantity': 1,
//     //       'price': controller.toDouble(controller.products.first['sell_price']),
//     //       'discount': 0.0,
//     //       'tax_rate': 11,
//     //     }
//     // ];

//     final List<JsonMap> draftItems = [
//       if (controller.products.isNotEmpty)
//         {
//           'product_sku': controller.products.first['sku'],
//           'quantity': 1,
//           'price': controller.toDouble(controller.products.first['sell_price']),
//           'discount': 0.0,
//           'tax_rate': 11,
//         }
//     ];

//     Get.bottomSheet(
//       isScrollControlled: true,
//       backgroundColor: sheetBg,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       StatefulBuilder(
//         builder: (ctx, setModalState) {
//           double grandTotal = 0;
//           for (final it in draftItems) {
//             final bruto = (it['quantity'] as int) * (it['price'] as double);
//             final dpp = (bruto - (it['discount'] as double)).clamp(0.0, bruto);
//             grandTotal += dpp + (dpp * ((it['tax_rate'] as int) / 100));
//           }

//           return Padding(
//             padding: EdgeInsets.only(
//               bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
//               left: 16,
//               right: 16,
//               top: 16,
//             ),
//             child: SingleChildScrollView(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   Text('Buat Penjualan (SO / Penawaran)',
//                       style: const TextStyle(
//                           fontSize: 17, fontWeight: FontWeight.bold)),
//                   const SizedBox(height: 12),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: ChoiceChip(
//                           label: const Text('Pesanan (SO)'),
//                           selected: docAction == 'so',
//                           onSelected: (_) =>
//                               setModalState(() => docAction = 'so'),
//                         ),
//                       ),
//                       const SizedBox(width: 8),
//                       Expanded(
//                         child: ChoiceChip(
//                           label: const Text('Penawaran (QT)'),
//                           selected: docAction == 'quotation',
//                           onSelected: (_) =>
//                               setModalState(() => docAction = 'quotation'),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 10),
//                   DropdownButtonFormField<int>(
//                     value: selectedCustomerId,
//                     decoration: const InputDecoration(
//                       labelText: 'Pelanggan (Customer)',
//                       border: OutlineInputBorder(),
//                     ),
//                     items: controller.customers
//                         .map((c) => DropdownMenuItem<int>(
//                               value: controller.toInt(c['id']),
//                               child: Text((c['name'] ?? '-').toString()),
//                             ))
//                         .toList(),
//                     onChanged: (v) =>
//                         setModalState(() => selectedCustomerId = v),
//                   ),
//                   const SizedBox(height: 10),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: TextField(
//                           controller: dateCtrl,
//                           decoration: const InputDecoration(
//                             labelText: 'Tanggal (YYYY-MM-DD)',
//                             border: OutlineInputBorder(),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 8),
//                       Expanded(
//                         child: TextField(
//                           controller: dueCtrl,
//                           decoration: const InputDecoration(
//                             labelText: 'Jatuh Tempo',
//                             border: OutlineInputBorder(),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 12),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const Text('Daftar Barang',
//                           style: TextStyle(fontWeight: FontWeight.bold)),
//                       TextButton.icon(
//                         onPressed: controller.products.isEmpty
//                             ? null
//                             : () {
//                                 setModalState(() {
//                                   draftItems.add({
//                                     'product_sku':
//                                         controller.products.first['sku'],
//                                     'quantity': 1,
//                                     'price': controller.toDouble(
//                                         controller.products.first['sell_price']),
//                                     'discount': 0.0,
//                                     'tax_rate': 11,
//                                   });
//                                 });
//                               },
//                         icon: const Icon(Icons.add, size: 16),
//                         label: const Text('Tambah Item'),
//                       ),
//                     ],
//                   ),
//                   ...draftItems.asMap().entries.map((entry) {
//                     final idx = entry.key;
//                     final row = entry.value;
//                     return Container(
//                       margin: const EdgeInsets.only(bottom: 8),
//                       padding: const EdgeInsets.all(10),
//                       decoration: BoxDecoration(
//                         border: Border.all(color: Colors.grey.shade400),
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: Column(
//                         children: [
//                           Row(
//                             children: [
//                               Expanded(
//                                 child: DropdownButtonFormField<String>(
//                                   value: row['product_sku']?.toString(),
//                                   isExpanded: true,
//                                   decoration: const InputDecoration(
//                                     labelText: 'Produk',
//                                     isDense: true,
//                                   ),
//                                   items: controller.products
//                                       .map((p) => DropdownMenuItem<String>(
//                                             value: p['sku'].toString(),
//                                             child: Text(
//                                               '[${p['sku']}] ${p['name']} (Stok: ${p['total_stock']})',
//                                               overflow: TextOverflow.ellipsis,
//                                             ),
//                                           ))
//                                       .toList(),
//                                   onChanged: (sku) {
//                                     if (sku == null) return;
//                                     final prod = controller.products.firstWhere(
//                                       (p) => p['sku'].toString() == sku,
//                                       orElse: () => {},
//                                     );
//                                     setModalState(() {
//                                       row['product_sku'] = sku;
//                                       row['price'] =
//                                           controller.toDouble(prod['sell_price']);
//                                     });
//                                   },
//                                 ),
//                               ),
//                               if (draftItems.length > 1)
//                                 IconButton(
//                                   icon: const Icon(Icons.delete,
//                                       color: Colors.red, size: 18),
//                                   onPressed: () => setModalState(
//                                       () => draftItems.removeAt(idx)),
//                                 ),
//                             ],
//                           ),
//                           const SizedBox(height: 8),
//                           Row(
//                             children: [
//                               Expanded(
//                                 child: TextFormField(
//                                   initialValue: row['quantity'].toString(),
//                                   keyboardType: TextInputType.number,
//                                   decoration: const InputDecoration(
//                                     labelText: 'Qty',
//                                     isDense: true,
//                                     border: OutlineInputBorder(),
//                                   ),
//                                   onChanged: (v) => setModalState(() =>
//                                       row['quantity'] =
//                                           (int.tryParse(v) ?? 1).clamp(1, 999999)),
//                                 ),
//                               ),
//                               const SizedBox(width: 8),
//                               Expanded(
//                                 flex: 2,
//                                 child: TextFormField(
//                                   key: ValueKey(
//                                       'price_${idx}_${row['product_sku']}'),
//                                   initialValue:
//                                       (row['price'] as double).round().toString(),
//                                   keyboardType: TextInputType.number,
//                                   decoration: const InputDecoration(
//                                     labelText: 'Harga (Rp)',
//                                     isDense: true,
//                                     border: OutlineInputBorder(),
//                                   ),
//                                   onChanged: (v) => setModalState(() =>
//                                       row['price'] = double.tryParse(v) ?? 0.0),
//                                 ),
//                               ),
//                               const SizedBox(width: 8),
//                               Expanded(
//                                 child: DropdownButtonFormField<int>(
//                                   value: row['tax_rate'] as int,
//                                   decoration: const InputDecoration(
//                                     labelText: 'PPN',
//                                     isDense: true,
//                                     border: OutlineInputBorder(),
//                                   ),
//                                   items: const [0, 11, 12]
//                                       .map((r) => DropdownMenuItem(
//                                           value: r, child: Text('$r%')))
//                                       .toList(),
//                                   onChanged: (v) => setModalState(
//                                       () => row['tax_rate'] = v ?? 0),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     );
//                   }),
//                   TextField(
//                     controller: notesCtrl,
//                     decoration: const InputDecoration(
//                       labelText: 'Catatan (Opsional)',
//                       border: OutlineInputBorder(),
//                     ),
//                   ),
//                   const SizedBox(height: 12),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const Text('Estimasi Grand Total:',
//                           style: TextStyle(fontWeight: FontWeight.bold)),
//                       Text(
//                         controller.formatRupiah(grandTotal),
//                         style: const TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w900,
//                             color: Color(0xFF4F46E5)),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 14),
//                   Obx(() => ElevatedButton(
//                         onPressed: controller.isSubmitting.value ||
//                                 selectedCustomerId == null ||
//                                 draftItems.isEmpty
//                             ? null
//                             : () => controller.createSale(
//                                   date: dateCtrl.text.trim(),
//                                   dueDate: dueCtrl.text.trim(),
//                                   contactId: selectedCustomerId!,
//                                   action: docAction,
//                                   notes: notesCtrl.text.trim(),
//                                   items: draftItems,
//                                 ),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: const Color(0xFF4F46E5),
//                           foregroundColor: Colors.white,
//                           padding: const EdgeInsets.symmetric(vertical: 14),
//                         ),
//                         child: Text(controller.isSubmitting.value
//                             ? 'Menyimpan...'
//                             : 'Simpan Dokumen'),
//                       )),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   // ==================== BOTTOM SHEET: CATAT PEMBAYARAN ====================
//   void _showPaymentSheet(
//     BuildContext context,
//     bool isDark,
//     Map<String, dynamic> inv,
//     double remaining,
//   ) {
//     final sheetBg = isDark ? const Color(0xFF1E293B) : Colors.white;
//     final dateCtrl = TextEditingController(text: _todayIso());
//     final amountCtrl = TextEditingController(text: remaining.round().toString());
//     final notesCtrl = TextEditingController();
//     String payType = 'Pelunasan';
//     String? selectedBank = controller.banks.isNotEmpty
//         ? controller.banks.first['code'].toString()
//         : null;

//     Get.bottomSheet(
//       isScrollControlled: true,
//       backgroundColor: sheetBg,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       StatefulBuilder(
//         builder: (ctx, setModalState) => Padding(
//           padding: EdgeInsets.only(
//             bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
//             left: 16,
//             right: 16,
//             top: 16,
//           ),
//           child: SingleChildScrollView(
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 Text(
//                   'Pembayaran ${inv['reference_no'] ?? ''}',
//                   style: const TextStyle(
//                       fontSize: 17, fontWeight: FontWeight.bold),
//                 ),
//                 const SizedBox(height: 12),
//                 DropdownButtonFormField<String>(
//                   value: payType,
//                   decoration: const InputDecoration(
//                     labelText: 'Jenis Pembayaran',
//                     border: OutlineInputBorder(),
//                   ),
//                   items: const ['DP', 'Cicilan', 'Pelunasan']
//                       .map((p) => DropdownMenuItem(value: p, child: Text(p)))
//                       .toList(),
//                   onChanged: (v) =>
//                       setModalState(() => payType = v ?? 'Pelunasan'),
//                 ),
//                 const SizedBox(height: 10),
//                 DropdownButtonFormField<String>(
//                   value: selectedBank,
//                   decoration: const InputDecoration(
//                     labelText: 'Masuk ke Kas / Bank',
//                     border: OutlineInputBorder(),
//                   ),
//                   items: controller.banks
//                       .map((b) => DropdownMenuItem<String>(
//                             value: b['code'].toString(),
//                             child: Text('[${b['code']}] ${b['name']}'),
//                           ))
//                       .toList(),
//                   onChanged: (v) => setModalState(() => selectedBank = v),
//                 ),
//                 const SizedBox(height: 10),
//                 TextField(
//                   controller: dateCtrl,
//                   decoration: const InputDecoration(
//                     labelText: 'Tanggal Bayar (YYYY-MM-DD)',
//                     border: OutlineInputBorder(),
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 TextField(
//                   controller: amountCtrl,
//                   keyboardType: TextInputType.number,
//                   decoration: const InputDecoration(
//                     labelText: 'Nominal Bayar (Rp)',
//                     border: OutlineInputBorder(),
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 TextField(
//                   controller: notesCtrl,
//                   decoration: const InputDecoration(
//                     labelText: 'Catatan (Opsional)',
//                     border: OutlineInputBorder(),
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 Obx(() => ElevatedButton(
//                       onPressed: controller.isSubmitting.value ||
//                               selectedBank == null
//                           ? null
//                           : () => controller.recordPayment(
//                                 saleId: controller.toInt(inv['id']),
//                                 paymentDate: dateCtrl.text.trim(),
//                                 paymentAccountCode: selectedBank!,
//                                 amount:
//                                     double.tryParse(amountCtrl.text.trim()) ??
//                                         remaining,
//                                 paymentType: payType,
//                                 notes: notesCtrl.text.trim(),
//                               ),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.green.shade600,
//                         foregroundColor: Colors.white,
//                         padding: const EdgeInsets.symmetric(vertical: 14),
//                       ),
//                       child: Text(controller.isSubmitting.value
//                           ? 'Memproses...'
//                           : 'Simpan Pembayaran'),
//                     )),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   // ==================== BOTTOM SHEET: BUAT SURAT JALAN MULTI-INVOICE ====================
//   void _showCreateDeliverySheet(BuildContext context, bool isDark) {
//     final sheetBg = isDark ? const Color(0xFF1E293B) : Colors.white;
//     final dateCtrl = TextEditingController(text: _todayIso());
//     final driverCtrl = TextEditingController();
//     final notesCtrl = TextEditingController();

//     // Kumpulkan pelanggan unik yang memiliki invoice eligible
//     final Map<int, String> eligibleCustomers = {};
//     for (final inv in controller.eligibleInvoices) {
//       final cid = controller.toInt(inv['contact_id']);
//       final cname = ((inv['contact'] as Map?)?['name'] ?? 'Customer #$cid')
//           .toString();
//       if (cid > 0) eligibleCustomers[cid] = cname;
//     }

//     int? selectedCustomerId =
//         eligibleCustomers.isNotEmpty ? eligibleCustomers.keys.first : null;
//     final Map<int, int> qtyBySaleItemId = {};

//     Get.bottomSheet(
//       isScrollControlled: true,
//       backgroundColor: sheetBg,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       StatefulBuilder(
//         builder: (ctx, setModalState) {
//           final custInvoices = controller.eligibleInvoices
//               .where((inv) =>
//                   controller.toInt(inv['contact_id']) == selectedCustomerId)
//               .toList();

//           return Padding(
//             padding: EdgeInsets.only(
//               bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
//               left: 16,
//               right: 16,
//               top: 16,
//             ),
//             child: SingleChildScrollView(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   const Text(
//                     'Buat Surat Jalan (Multi-Invoice / Parsial)',
//                     style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 12),
//                   if (eligibleCustomers.isEmpty)
//                     const Padding(
//                       padding: EdgeInsets.symmetric(vertical: 20),
//                       child: Text(
//                         'Tidak ada Invoice yang memiliki sisa barang untuk dikirim.',
//                         textAlign: TextAlign.center,
//                       ),
//                     )
//                   else ...[
//                     DropdownButtonFormField<int>(
//                       value: selectedCustomerId,
//                       decoration: const InputDecoration(
//                         labelText: 'Pilih Pelanggan',
//                         border: OutlineInputBorder(),
//                       ),
//                       items: eligibleCustomers.entries
//                           .map((e) => DropdownMenuItem<int>(
//                                 value: e.key,
//                                 child: Text(e.value),
//                               ))
//                           .toList(),
//                       onChanged: (v) {
//                         setModalState(() {
//                           selectedCustomerId = v;
//                           qtyBySaleItemId.clear();
//                         });
//                       },
//                     ),
//                     const SizedBox(height: 10),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: TextField(
//                             controller: dateCtrl,
//                             decoration: const InputDecoration(
//                               labelText: 'Tgl Kirim (YYYY-MM-DD)',
//                               border: OutlineInputBorder(),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 8),
//                         Expanded(
//                           child: TextField(
//                             controller: driverCtrl,
//                             decoration: const InputDecoration(
//                               labelText: 'Supir / Nopol',
//                               border: OutlineInputBorder(),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 12),
//                     ...custInvoices.map((inv) {
//                       final saleId = controller.toInt(inv['id']);
//                       final items =
//                           (inv['items'] is List) ? inv['items'] as List : [];
//                       return Container(
//                         margin: const EdgeInsets.only(bottom: 10),
//                         padding: const EdgeInsets.all(10),
//                         decoration: BoxDecoration(
//                           border: Border.all(color: Colors.teal.shade300),
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               '${inv['reference_no'] ?? 'SO #$saleId'} (${inv['payment_status'] ?? '-'})',
//                               style: const TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   color: Color(0xFF0D9488)),
//                             ),
//                             const SizedBox(height: 6),
//                             ...items.map((raw) {
//                               final it = raw as Map;
//                               final itemId = controller.toInt(it['id']);
//                               final maxRem = controller.toInt(it['quantity']) -
//                                   controller.toInt(it['delivered_qty']);
//                               if (maxRem <= 0) return const SizedBox.shrink();
//                               final prod = it['product'] as Map?;
//                               final currentVal = qtyBySaleItemId[itemId] ?? 0;

//                               return Padding(
//                                 padding: const EdgeInsets.only(bottom: 6),
//                                 child: Row(
//                                   children: [
//                                     Expanded(
//                                       child: Text(
//                                         '${prod?['name'] ?? it['product_sku']}\nSisa: $maxRem ${prod?['unit'] ?? 'Unit'}',
//                                         style: const TextStyle(fontSize: 12),
//                                       ),
//                                     ),
//                                     SizedBox(
//                                       width: 86,
//                                       child: TextFormField(
//                                         key: ValueKey('sj_$itemId'),
//                                         initialValue: currentVal.toString(),
//                                         keyboardType: TextInputType.number,
//                                         textAlign: TextAlign.center,
//                                         decoration: const InputDecoration(
//                                           labelText: 'Kirim',
//                                           isDense: true,
//                                           border: OutlineInputBorder(),
//                                         ),
//                                         onChanged: (v) {
//                                           final parsed =
//                                               (int.tryParse(v) ?? 0)
//                                                   .clamp(0, maxRem);
//                                           setModalState(() =>
//                                               qtyBySaleItemId[itemId] = parsed);
//                                         },
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               );
//                             }),
//                           ],
//                         ),
//                       );
//                     }),
//                     TextField(
//                       controller: notesCtrl,
//                       decoration: const InputDecoration(
//                         labelText: 'Catatan Surat Jalan (Opsional)',
//                         border: OutlineInputBorder(),
//                       ),
//                     ),
//                     const SizedBox(height: 14),
//                     Obx(() => ElevatedButton(
//                           onPressed: controller.isSubmitting.value ||
//                                   selectedCustomerId == null
//                               ? null
//                               : () {
//                                   final List<JsonMap> payloadItems = [];
//                                   for (final inv in custInvoices) {
//                                     final sId = controller.toInt(inv['id']);
//                                     final items = (inv['items'] is List)
//                                         ? inv['items'] as List
//                                         : [];
//                                     for (final raw in items) {
//                                       final itemId =
//                                           controller.toInt((raw as Map)['id']);
//                                       final qty = qtyBySaleItemId[itemId] ?? 0;
//                                       if (qty > 0) {
//                                         payloadItems.add({
//                                           'sale_id': sId,
//                                           'sale_item_id': itemId,
//                                           'quantity': qty,
//                                         });
//                                       }
//                                     }
//                                   }
//                                   if (payloadItems.isEmpty) {
//                                     Get.snackbar(
//                                       'Validasi',
//                                       'Masukkan minimal 1 kuantitas barang yang akan dikirim.',
//                                       backgroundColor: Colors.amber.shade100,
//                                       colorText: Colors.amber.shade900,
//                                     );
//                                     return;
//                                   }
//                                   controller.createDelivery(
//                                     contactId: selectedCustomerId!,
//                                     deliveryDate: dateCtrl.text.trim(),
//                                     driverInfo: driverCtrl.text.trim(),
//                                     notes: notesCtrl.text.trim(),
//                                     items: payloadItems,
//                                   );
//                                 },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: const Color(0xFF0D9488),
//                             foregroundColor: Colors.white,
//                             padding: const EdgeInsets.symmetric(vertical: 14),
//                           ),
//                           child: Text(controller.isSubmitting.value
//                               ? 'Memproses...'
//                               : 'Buat Surat Jalan'),
//                         )),
//                   ],
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   // ==================== BOTTOM SHEET: RETUR SURAT JALAN ====================
//   void _showReturnDeliverySheet(
//     BuildContext context,
//     bool isDark,
//     Map<String, dynamic> delivery,
//   ) {
//     final sheetBg = isDark ? const Color(0xFF1E293B) : Colors.white;
//     final reasonCtrl = TextEditingController();
//     int? selectedWh = controller.warehouses.isNotEmpty
//         ? controller.toInt(controller.warehouses.first['id'])
//         : null;

//     Get.bottomSheet(
//       isScrollControlled: true,
//       backgroundColor: sheetBg,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       StatefulBuilder(
//         builder: (ctx, setModalState) => Padding(
//           padding: EdgeInsets.only(
//             bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
//             left: 16,
//             right: 16,
//             top: 16,
//           ),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               Text(
//                 'Retur ${delivery['sj_number'] ?? ''}',
//                 style:
//                     const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 12),
//               DropdownButtonFormField<int>(
//                 value: selectedWh,
//                 decoration: const InputDecoration(
//                   labelText: 'Gudang Tujuan Pengembalian Stok',
//                   border: OutlineInputBorder(),
//                 ),
//                 items: controller.warehouses
//                     .map((w) => DropdownMenuItem<int>(
//                           value: controller.toInt(w['id']),
//                           child: Text((w['name'] ?? '-').toString()),
//                         ))
//                     .toList(),
//                 onChanged: (v) => setModalState(() => selectedWh = v),
//               ),
//               const SizedBox(height: 10),
//               TextField(
//                 controller: reasonCtrl,
//                 decoration: const InputDecoration(
//                   labelText: 'Alasan Retur',
//                   border: OutlineInputBorder(),
//                 ),
//               ),
//               const SizedBox(height: 14),
//               Obx(() => ElevatedButton(
//                     onPressed: controller.isSubmitting.value ||
//                             selectedWh == null
//                         ? null
//                         : () {
//                             if (reasonCtrl.text.trim().isEmpty) {
//                               Get.snackbar(
//                                 'Validasi',
//                                 'Alasan retur wajib diisi.',
//                                 backgroundColor: Colors.amber.shade100,
//                                 colorText: Colors.amber.shade900,
//                               );
//                               return;
//                             }
//                             controller.returnDelivery(
//                               deliveryId: controller.toInt(delivery['id']),
//                               warehouseId: selectedWh!,
//                               reason: reasonCtrl.text.trim(),
//                             );
//                           },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.red.shade600,
//                       foregroundColor: Colors.white,
//                       padding: const EdgeInsets.symmetric(vertical: 14),
//                     ),
//                     child: Text(controller.isSubmitting.value
//                         ? 'Memproses...'
//                         : 'Konfirmasi Retur'),
//                   )),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _statusPill(String status, bool isDark) {
//     Color color = Colors.blue;
//     if (status == 'Selesai' || status == 'Terkirim' || status == 'Terkirim Penuh') {
//       color = Colors.green;
//     } else if (status == 'Diretur' || status == 'Ditolak') {
//       color = Colors.red;
//     } else if (status == 'Menunggu Persetujuan' || status == 'Dikirim Sebagian') {
//       color = Colors.amber.shade700;
//     }
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
//       decoration: BoxDecoration(
//         color: color.withOpacity(isDark ? 0.25 : 0.12),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Text(
//         status,
//         style: TextStyle(
//           fontSize: 10,
//           fontWeight: FontWeight.bold,
//           color: color,
//         ),
//       ),
//     );
//   }
// }

// lib/views/sales/sales_management_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/sale_controller.dart';

class SalesManagementView extends StatefulWidget {
  const SalesManagementView({super.key});

  @override
  State<SalesManagementView> createState() => _SalesManagementViewState();
}

class _SalesManagementViewState extends State<SalesManagementView>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late final SaleController controller;
  final TextEditingController _searchCtrl = TextEditingController();

  static const _statusOptions = [
    '',
    'Penawaran',
    'Menunggu Persetujuan',
    'Pesanan',
    'Pengiriman',
    'Dibayar Sebagian',
    'Tagihan',
    'Selesai',
    'Diretur',
    'Ditolak',
  ];

  @override
  void initState() {
    super.initState();
    controller = Get.put(SaleController());
    _tabController = TabController(length: 4, vsync: this);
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

  String _todayIso() => DateTime.now().toIso8601String().split('T').first;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC);
    final cardColor = isDark ? const Color(0xFF1E293B) : Colors.white;
    final borderColor =
        isDark ? const Color(0xFF334155) : Colors.grey.shade200;
    final textPrimary =
        isDark ? const Color(0xFFF8FAFC) : const Color(0xFF1E293B);
    final textSecondary =
        isDark ? const Color(0xFF94A3B8) : Colors.grey.shade600;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: Text(
          'sales_mgmt_title'.tr,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        backgroundColor:
            isDark ? const Color(0xFF1E293B) : const Color(0xFF4F46E5),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () => controller.refreshAll(force: true),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          labelStyle:
              const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          tabs: [
            Tab(text: 'sales_tab_orders'.tr),
            Tab(text: 'sales_tab_invoices'.tr),
            Tab(text: 'sales_tab_deliveries'.tr),
            Tab(text: 'sales_tab_aging'.tr),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildOrdersTab(context, isDark, cardColor, borderColor, textPrimary,
              textSecondary),
          _buildInvoicesTab(context, isDark, cardColor, borderColor,
              textPrimary, textSecondary),
          _buildDeliveriesTab(context, isDark, cardColor, borderColor,
              textPrimary, textSecondary),
          _buildAgingTab(context, isDark, cardColor, borderColor, textPrimary,
              textSecondary),
        ],
      ),
      floatingActionButton: _buildFab(context, isDark),
    );
  }

  Widget? _buildFab(BuildContext context, bool isDark) {
    if (_tabController.index == 0) {
      return FloatingActionButton.extended(
        onPressed: () => _showCreateSaleSheet(context, isDark),
        backgroundColor: const Color(0xFF4F46E5),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: Text('sales_new_order'.tr,
            style: const TextStyle(fontWeight: FontWeight.bold)),
      );
    }
    if (_tabController.index == 2) {
      return FloatingActionButton.extended(
        onPressed: () => _showCreateDeliverySheet(context, isDark),
        backgroundColor: const Color(0xFF0D9488),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.local_shipping_rounded),
        label: Text('sales_new_sj'.tr,
            style: const TextStyle(fontWeight: FontWeight.bold)),
      );
    }
    return null;
  }

  // ==================== TAB 1: PESANAN & PENAWARAN ====================
  Widget _buildOrdersTab(
    BuildContext context,
    bool isDark,
    Color cardColor,
    Color borderColor,
    Color textPrimary,
    Color textSecondary,
  ) {
    return Column(
      children: [
        Container(
          color: cardColor,
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
          child: Column(
            children: [
              TextField(
                controller: _searchCtrl,
                onChanged: (v) => controller.searchQuery.value = v,
                style: TextStyle(color: textPrimary, fontSize: 14),
                decoration: InputDecoration(
                  hintText: 'sales_search_hint'.tr,
                  hintStyle: TextStyle(fontSize: 13, color: textSecondary),
                  prefixIcon: Icon(Icons.search, color: textSecondary),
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
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 34,
                child: Obx(() {
                  final active = controller.statusFilter.value;
                  return ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _statusOptions.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 6),
                    itemBuilder: (_, i) {
                      final st = _statusOptions[i];
                      final selected = active == st;
                      return ChoiceChip(
                        label: Text(
                          st.isEmpty ? 'all'.tr : st,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: selected ? Colors.white : textPrimary,
                          ),
                        ),
                        selected: selected,
                        selectedColor: const Color(0xFF4F46E5),
                        backgroundColor: isDark
                            ? const Color(0xFF0F172A)
                            : Colors.grey.shade100,
                        onSelected: (_) {
                          controller.statusFilter.value = st;
                          controller.fetchOrders();
                        },
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
        Expanded(
          child: Obx(() {
            if (controller.isLoadingOrders.value && controller.sales.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
            final list = controller.filteredSales;
            if (list.isEmpty) {
              return Center(
                child: Text('sales_empty'.tr,
                    style: TextStyle(color: textSecondary)),
              );
            }
            return RefreshIndicator(
              onRefresh: () => controller.fetchOrders(force: true),
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
                itemCount: list.length,
                itemBuilder: (_, i) {
                  final s = list[i];
                  final id = controller.toInt(s['id']);
                  final status = (s['status'] ?? '').toString();
                  final payStatus = (s['payment_status'] ?? '-').toString();
                  final delStatus = (s['delivery_status'] ?? '-').toString();
                  final custName =
                      ((s['contact'] as Map?)?['name'] ?? '-').toString();
                  final total = controller.toDouble(s['total']);
                  final paid = controller.toDouble(s['paid_amount']);

                  return Card(
                    elevation: 0,
                    color: cardColor,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      side: BorderSide(color: borderColor),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  (s['reference_no'] ?? 'SO #$id').toString(),
                                  style: const TextStyle(
                                    fontFamily: 'monospace',
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF4F46E5),
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                              _statusPill(status, isDark),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            custName,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${s['date'] ?? '-'}  •  $payStatus  •  $delStatus',
                            style:
                                TextStyle(fontSize: 11, color: textSecondary),
                          ),
                          Divider(height: 18, color: borderColor),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Total',
                                      style: TextStyle(
                                          fontSize: 11, color: textSecondary)),
                                  Text(
                                    controller.formatRupiah(total),
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w900,
                                      color: textPrimary,
                                    ),
                                  ),
                                ],
                              ),
                              if (paid > 0)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text('Dibayar',
                                        style: TextStyle(
                                            fontSize: 11,
                                            color: textSecondary)),
                                    Text(
                                      controller.formatRupiah(paid),
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        color: isDark
                                            ? Colors.green.shade300
                                            : Colors.green.shade700,
                                      ),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                          if (status == 'Penawaran' ||
                              status == 'Menunggu Persetujuan') ...[
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                if (status == 'Penawaran')
                                  Expanded(
                                    child: ElevatedButton.icon(
                                      onPressed: () => controller
                                          .runOrderAction(id, 'convert'),
                                      icon: const Icon(Icons.swap_horiz,
                                          size: 16),
                                      label: const Text('Konversi ke SO'),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            const Color(0xFF2563EB),
                                        foregroundColor: Colors.white,
                                      ),
                                    ),
                                  ),
                                if (status == 'Menunggu Persetujuan') ...[
                                  Expanded(
                                    child: ElevatedButton.icon(
                                      onPressed: () => controller
                                          .runOrderAction(id, 'approve'),
                                      icon: const Icon(Icons.check, size: 16),
                                      label: const Text('Approve'),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.green.shade600,
                                        foregroundColor: Colors.white,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: OutlinedButton.icon(
                                      onPressed: () => controller
                                          .runOrderAction(id, 'reject'),
                                      icon: const Icon(Icons.close,
                                          size: 16, color: Colors.red),
                                      label: const Text('Tolak',
                                          style: TextStyle(color: Colors.red)),
                                      style: OutlinedButton.styleFrom(
                                        side:
                                            const BorderSide(color: Colors.red),
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          }),
        ),
      ],
    );
  }

  // ==================== TAB 2: INVOICE & PEMBAYARAN ====================
  Widget _buildInvoicesTab(
    BuildContext context,
    bool isDark,
    Color cardColor,
    Color borderColor,
    Color textPrimary,
    Color textSecondary,
  ) {
    return Column(
      children: [
        Container(
          color: cardColor,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Obx(() {
            final mode = controller.invoiceFilter.value;
            return Row(
              children: [
                Expanded(
                  child: ChoiceChip(
                    label: Text(
                      'Belum Lunas (${controller.unpaidInvoices.length})',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: mode == 'unpaid' ? Colors.white : textPrimary,
                      ),
                    ),
                    selected: mode == 'unpaid',
                    selectedColor: Colors.orange.shade600,
                    onSelected: (_) =>
                        controller.invoiceFilter.value = 'unpaid',
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ChoiceChip(
                    label: Text(
                      'Lunas (${controller.paidInvoices.length})',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: mode == 'paid' ? Colors.white : textPrimary,
                      ),
                    ),
                    selected: mode == 'paid',
                    selectedColor: Colors.green.shade600,
                    onSelected: (_) => controller.invoiceFilter.value = 'paid',
                  ),
                ),
              ],
            );
          }),
        ),
        Expanded(
          child: Obx(() {
            if (controller.isLoadingInvoices.value &&
                controller.unpaidInvoices.isEmpty &&
                controller.paidInvoices.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
            final list = controller.invoiceFilter.value == 'unpaid'
                ? controller.unpaidInvoices
                : controller.paidInvoices;

            if (list.isEmpty) {
              return Center(
                child: Text('sales_invoices_empty'.tr,
                    style: TextStyle(color: textSecondary)),
              );
            }

            return RefreshIndicator(
              onRefresh: () => controller.fetchInvoices(force: true),
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: list.length,
                itemBuilder: (_, i) {
                  final inv = list[i];
                  final id = controller.toInt(inv['id']);
                  final total = controller.toDouble(inv['total']);
                  final paid = controller.toDouble(inv['paid_amount']);
                  final remaining = (total - paid).clamp(0.0, double.infinity);
                  final custName =
                      ((inv['contact'] as Map?)?['name'] ?? '-').toString();

                  return Card(
                    elevation: 0,
                    color: cardColor,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      side: BorderSide(color: borderColor),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                (inv['reference_no'] ?? 'SO #$id').toString(),
                                style: const TextStyle(
                                  fontFamily: 'monospace',
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF4F46E5),
                                ),
                              ),
                              _statusPill(
                                  (inv['delivery_status'] ?? '-').toString(),
                                  isDark),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(custName,
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                  color: textPrimary)),
                          Text(
                            'Jatuh Tempo: ${inv['due_date'] ?? '-'}',
                            style:
                                TextStyle(fontSize: 12, color: textSecondary),
                          ),
                          Divider(height: 18, color: borderColor),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Total Tagihan',
                                      style: TextStyle(
                                          fontSize: 11, color: textSecondary)),
                                  Text(controller.formatRupiah(total),
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: textPrimary)),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text('Sisa Tagihan',
                                      style: TextStyle(
                                          fontSize: 11, color: textSecondary)),
                                  Text(
                                    controller.formatRupiah(remaining),
                                    style: TextStyle(
                                      fontWeight: FontWeight.w900,
                                      fontSize: 14,
                                      color: remaining > 0
                                          ? Colors.red.shade500
                                          : Colors.green.shade600,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          if (remaining > 1) ...[
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: () => _showPaymentSheet(
                                    context, isDark, inv, remaining),
                                icon: const Icon(Icons.payments_rounded,
                                    size: 17),
                                label:
                                    const Text('Catat Pembayaran (DP / Lunas)'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green.shade600,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          }),
        ),
      ],
    );
  }

  // ==================== TAB 3: SURAT JALAN ====================
  Widget _buildDeliveriesTab(
    BuildContext context,
    bool isDark,
    Color cardColor,
    Color borderColor,
    Color textPrimary,
    Color textSecondary,
  ) {
    return Obx(() {
      if (controller.isLoadingDeliveries.value &&
          controller.deliveries.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }
      if (controller.deliveries.isEmpty) {
        return Center(
          child: Text('sales_deliveries_empty'.tr,
              style: TextStyle(color: textSecondary)),
        );
      }

      return RefreshIndicator(
        onRefresh: () => controller.fetchDeliveries(force: true),
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
          itemCount: controller.deliveries.length,
          itemBuilder: (_, i) {
            final d = controller.deliveries[i];
            final id = controller.toInt(d['id']);
            final status = (d['status'] ?? 'Terkirim').toString();
            final custName =
                ((d['contact'] as Map?)?['name'] ?? '-').toString();
            final items = (d['items'] is List) ? d['items'] as List : [];

            return Card(
              elevation: 0,
              color: cardColor,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                side: BorderSide(color: borderColor),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          (d['sj_number'] ?? 'SJ #$id').toString(),
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0D9488),
                          ),
                        ),
                        _statusPill(status, isDark),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(custName,
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: textPrimary)),
                    Text(
                      'Tgl Kirim: ${d['delivery_date'] ?? '-'}${(d['driver_info'] ?? '').toString().isNotEmpty ? ' • ${d['driver_info']}' : ''}',
                      style: TextStyle(fontSize: 12, color: textSecondary),
                    ),
                    Divider(height: 18, color: borderColor),
                    ...items.map((raw) {
                      final it = raw as Map;
                      final prod = it['product'] as Map?;
                      final sale = it['sale'] as Map?;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                '• ${prod?['name'] ?? it['product_sku']} (${sale?['reference_no'] ?? '-'})',
                                style:
                                    TextStyle(fontSize: 12, color: textPrimary),
                              ),
                            ),
                            Text(
                              '${it['quantity']} ${prod?['unit'] ?? 'Unit'}',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF0D9488),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                    if (status != 'Diretur') ...[
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () =>
                              _showReturnDeliverySheet(context, isDark, d),
                          icon: const Icon(Icons.undo_rounded,
                              size: 16, color: Colors.red),
                          label: const Text('Retur Surat Jalan',
                              style: TextStyle(color: Colors.red)),
                          style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Colors.red)),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
      );
    });
  }

  // ==================== TAB 4: AGING PIUTANG ====================
  Widget _buildAgingTab(
    BuildContext context,
    bool isDark,
    Color cardColor,
    Color borderColor,
    Color textPrimary,
    Color textSecondary,
  ) {
    return Obx(() {
      if (controller.isLoadingAging.value && controller.agingDetails.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }
      final ag = controller.agingSummary;
      final buckets = [
        ('Belum Jatuh Tempo', ag['belum_jatuh_tempo'] ?? 0, Colors.green),
        ('1 - 30 Hari', ag['1_30_hari'] ?? 0, Colors.amber),
        ('31 - 60 Hari', ag['31_60_hari'] ?? 0, Colors.orange),
        ('61 - 90 Hari', ag['61_90_hari'] ?? 0, Colors.deepOrange),
        ('> 90 Hari', ag['lebih_90_hari'] ?? 0, Colors.red),
      ];

      return RefreshIndicator(
        onRefresh: () => controller.fetchAging(force: true),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: borderColor),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total Piutang Beredar',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: textSecondary)),
                  Text(
                    controller.formatRupiah(controller.totalPiutang.value),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF4F46E5),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 82,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: buckets.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final b = buckets[i];
                  return Container(
                    width: 148,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: b.$3.withOpacity(isDark ? 0.18 : 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: b.$3.withOpacity(0.4)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(b.$1,
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: b.$3)),
                        const SizedBox(height: 4),
                        Text(
                          controller.formatRupiah(b.$2),
                          style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w900,
                              color: textPrimary),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            if (controller.agingDetails.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 40),
                child: Center(
                  child: Text('Semua piutang pelanggan telah lunas!',
                      style: TextStyle(color: textSecondary)),
                ),
              )
            else
              ...controller.agingDetails.map((row) {
                final overdue = controller.toInt(row['days_overdue']);
                final isSafe = row['category'] == 'belum_jatuh_tempo';
                return Card(
                  elevation: 0,
                  color: cardColor,
                  margin: const EdgeInsets.only(bottom: 10),
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: borderColor),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    title: Text(
                      (row['customer'] ?? '-').toString(),
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: textPrimary),
                    ),
                    subtitle: Text(
                      '${row['reference_no']} • JT: ${row['due_date']}',
                      style: TextStyle(fontSize: 12, color: textSecondary),
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          controller.formatRupiah(
                              controller.toDouble(row['total'])),
                          style: TextStyle(
                              fontWeight: FontWeight.w900, color: textPrimary),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          isSafe ? 'Aman' : 'Telat $overdue hr',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: isSafe ? Colors.green : Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
          ],
        ),
      );
    });
  }

  // ==================== BOTTOM SHEET: BUAT SO / QUOTATION ====================
  void _showCreateSaleSheet(BuildContext context, bool isDark) {
    final sheetBg = isDark ? const Color(0xFF1E293B) : Colors.white;
    final dateCtrl = TextEditingController(text: _todayIso());
    final dueCtrl = TextEditingController(text: _todayIso());
    final notesCtrl = TextEditingController();
    int? selectedCustomerId = controller.customers.isNotEmpty
        ? controller.toInt(controller.customers.first['id'])
        : null;
    String docAction = 'so';
    String modalError = '';

    final List<JsonMap> draftItems = [
      if (controller.products.isNotEmpty)
        {
          'product_sku': controller.products.first['sku'],
          'quantity': 1,
          'price': controller.toDouble(controller.products.first['sell_price']),
          'discount': 0.0,
          'tax_rate': 11,
        }
    ];

    Get.bottomSheet(
      isScrollControlled: true,
      backgroundColor: sheetBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      StatefulBuilder(
        builder: (ctx, setModalState) {
          double grandTotal = 0;
          final Map<String, int> totalQtyBySku = {};
          for (final it in draftItems) {
            final sku = (it['product_sku'] ?? '').toString();
            final qty = controller.toInt(it['quantity']);
            if (sku.isNotEmpty) {
              totalQtyBySku[sku] = (totalQtyBySku[sku] ?? 0) + qty;
            }
            final bruto = qty * controller.toDouble(it['price']);
            final dpp =
                (bruto - controller.toDouble(it['discount'])).clamp(0.0, bruto);
            grandTotal += dpp + (dpp * (controller.toInt(it['tax_rate']) / 100));
          }

          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
              left: 16,
              right: 16,
              top: 16,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('Buat Penjualan (SO / Penawaran)',
                      style:
                          TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                  if (modalError.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.red.shade900.withOpacity(0.35)
                            : Colors.red.shade50,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: isDark
                                ? Colors.red.shade700
                                : Colors.red.shade300),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.warning_amber_rounded,
                              size: 18, color: Colors.red.shade600),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              modalError,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: isDark
                                    ? Colors.red.shade200
                                    : Colors.red.shade800,
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () => setModalState(() => modalError = ''),
                            child: Icon(Icons.close,
                                size: 16, color: Colors.red.shade400),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: ChoiceChip(
                          label: const Text('Pesanan (SO)'),
                          selected: docAction == 'so',
                          onSelected: (_) => setModalState(() {
                            docAction = 'so';
                            modalError = '';
                          }),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ChoiceChip(
                          label: const Text('Penawaran (QT)'),
                          selected: docAction == 'quotation',
                          onSelected: (_) => setModalState(() {
                            docAction = 'quotation';
                            modalError = '';
                          }),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<int>(
                    dropdownColor: sheetBg,
                    value: selectedCustomerId,
                    decoration: const InputDecoration(
                      labelText: 'Pelanggan (Customer)',
                      border: OutlineInputBorder(),
                    ),
                    items: controller.customers
                        .map((c) => DropdownMenuItem<int>(
                              value: controller.toInt(c['id']),
                              child: Text((c['name'] ?? '-').toString()),
                            ))
                        .toList(),
                    onChanged: (v) =>
                        setModalState(() => selectedCustomerId = v),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: dateCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Tanggal (YYYY-MM-DD)',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: dueCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Jatuh Tempo',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Daftar Barang',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      TextButton.icon(
                        onPressed: controller.products.isEmpty
                            ? null
                            : () {
                                setModalState(() {
                                  modalError = '';
                                  draftItems.add({
                                    'product_sku':
                                        controller.products.first['sku'],
                                    'quantity': 1,
                                    'price': controller.toDouble(
                                        controller.products.first['sell_price']),
                                    'discount': 0.0,
                                    'tax_rate': 11,
                                  });
                                });
                              },
                        icon: const Icon(Icons.add, size: 16),
                        label: const Text('Tambah Item'),
                      ),
                    ],
                  ),
                  ...draftItems.asMap().entries.map((entry) {
                    final idx = entry.key;
                    final row = entry.value;
                    final rowSku = (row['product_sku'] ?? '').toString();
                    final selectedProd = controller.products.firstWhere(
                      (p) => (p['sku'] ?? '').toString() == rowSku,
                      orElse: () => <String, dynamic>{},
                    );
                    final availStock =
                        controller.toInt(selectedProd['total_stock']);
                    final totalSkuReq = totalQtyBySku[rowSku] ?? 0;
                    final isOutOfStock = docAction == 'so' &&
                        rowSku.isNotEmpty &&
                        availStock <= 0;
                    final isOverStock = docAction == 'so' &&
                        rowSku.isNotEmpty &&
                        availStock > 0 &&
                        totalSkuReq > availStock;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: (isOutOfStock || isOverStock)
                            ? (isDark
                                ? Colors.red.shade900.withOpacity(0.18)
                                : Colors.red.shade50.withOpacity(0.6))
                            : null,
                        border: Border.all(
                          color: isOutOfStock
                              ? Colors.red.shade400
                              : (isOverStock
                                  ? Colors.amber.shade600
                                  : Colors.grey.shade400),
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: DropdownButtonFormField<String>(
                                  dropdownColor: sheetBg,
                                  value: row['product_sku']?.toString(),
                                  isExpanded: true,
                                  decoration: const InputDecoration(
                                    labelText: 'Produk',
                                    isDense: true,
                                  ),
                                  items: controller.products.map((p) {
                                    final stk =
                                        controller.toInt(p['total_stock']);
                                    return DropdownMenuItem<String>(
                                      value: p['sku'].toString(),
                                      child: Text(
                                        '[${p['sku']}] ${p['name']} (Stok: $stk${stk <= 0 ? ' - KOSONG' : ''})',
                                        overflow: TextOverflow.ellipsis,
                                        style: stk <= 0
                                            ? TextStyle(
                                                color: Colors.red.shade500,
                                                fontWeight: FontWeight.bold,
                                              )
                                            : null,
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (sku) {
                                    if (sku == null) return;
                                    final prod = controller.products.firstWhere(
                                      (p) => p['sku'].toString() == sku,
                                      orElse: () => <String, dynamic>{},
                                    );
                                    setModalState(() {
                                      modalError = '';
                                      row['product_sku'] = sku;
                                      row['price'] = controller
                                          .toDouble(prod['sell_price']);
                                    });
                                  },
                                ),
                              ),
                              if (draftItems.length > 1)
                                IconButton(
                                  icon: const Icon(Icons.delete,
                                      color: Colors.red, size: 18),
                                  onPressed: () => setModalState(() {
                                    modalError = '';
                                    draftItems.removeAt(idx);
                                  }),
                                ),
                            ],
                          ),
                          if (isOutOfStock)
                            Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: Text(
                                'Stok kosong (0) — SO tidak dapat dibuat',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red.shade500,
                                ),
                              ),
                            ),
                          if (isOverStock)
                            Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: Text(
                                'Melebihi stok tersedia ($availStock)',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.amber.shade700,
                                ),
                              ),
                            ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  initialValue: row['quantity'].toString(),
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(
                                    labelText: 'Qty',
                                    isDense: true,
                                    border: OutlineInputBorder(),
                                  ),
                                  onChanged: (v) => setModalState(() {
                                    modalError = '';
                                    row['quantity'] = (int.tryParse(v) ?? 1)
                                        .clamp(1, 999999);
                                  }),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                flex: 2,
                                child: TextFormField(
                                  key: ValueKey(
                                      'price_${idx}_${row['product_sku']}'),
                                  initialValue: (row['price'] as double)
                                      .round()
                                      .toString(),
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(
                                    labelText: 'Harga (Rp)',
                                    isDense: true,
                                    border: OutlineInputBorder(),
                                  ),
                                  onChanged: (v) => setModalState(() =>
                                      row['price'] = double.tryParse(v) ?? 0.0),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: DropdownButtonFormField<int>(
                                  dropdownColor: sheetBg,
                                  value: row['tax_rate'] as int,
                                  decoration: const InputDecoration(
                                    labelText: 'PPN',
                                    isDense: true,
                                    border: OutlineInputBorder(),
                                  ),
                                  items: const [0, 11, 12]
                                      .map((r) => DropdownMenuItem(
                                          value: r, child: Text('$r%')))
                                      .toList(),
                                  onChanged: (v) => setModalState(
                                      () => row['tax_rate'] = v ?? 0),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }),
                  TextField(
                    controller: notesCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Catatan (Opsional)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Estimasi Grand Total:',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(
                        controller.formatRupiah(grandTotal),
                        style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF4F46E5)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Obx(() => ElevatedButton(
                        onPressed: controller.isSubmitting.value ||
                                selectedCustomerId == null ||
                                draftItems.isEmpty
                            ? null
                            : () {
                                if (docAction == 'so') {
                                  final stockErr =
                                      controller.validateStockForSo(draftItems);
                                  if (stockErr != null) {
                                    setModalState(() => modalError = stockErr);
                                    controller.showStockAlert(stockErr);
                                    return;
                                  }
                                }
                                controller.createSale(
                                  date: dateCtrl.text.trim(),
                                  dueDate: dueCtrl.text.trim(),
                                  contactId: selectedCustomerId!,
                                  action: docAction,
                                  notes: notesCtrl.text.trim(),
                                  items: draftItems,
                                );
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF4F46E5),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: Text(controller.isSubmitting.value
                            ? 'Menyimpan...'
                            : 'Simpan Dokumen'),
                      )),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ==================== BOTTOM SHEET: CATAT PEMBAYARAN ====================
  void _showPaymentSheet(
    BuildContext context,
    bool isDark,
    JsonMap inv,
    double remaining,
  ) {
    final sheetBg = isDark ? const Color(0xFF1E293B) : Colors.white;
    final dateCtrl = TextEditingController(text: _todayIso());
    final amountCtrl = TextEditingController(text: remaining.round().toString());
    final notesCtrl = TextEditingController();
    String payType = 'Pelunasan';
    String? selectedBank = controller.banks.isNotEmpty
        ? controller.banks.first['code'].toString()
        : null;

    Get.bottomSheet(
      isScrollControlled: true,
      backgroundColor: sheetBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
            left: 16,
            right: 16,
            top: 16,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Pembayaran ${inv['reference_no'] ?? ''}',
                  style: const TextStyle(
                      fontSize: 17, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  dropdownColor: sheetBg,
                  value: payType,
                  decoration: const InputDecoration(
                    labelText: 'Jenis Pembayaran',
                    border: OutlineInputBorder(),
                  ),
                  items: const ['DP', 'Cicilan', 'Pelunasan']
                      .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                      .toList(),
                  onChanged: (v) =>
                      setModalState(() => payType = v ?? 'Pelunasan'),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  dropdownColor: sheetBg,
                  value: selectedBank,
                  decoration: const InputDecoration(
                    labelText: 'Masuk ke Kas / Bank',
                    border: OutlineInputBorder(),
                  ),
                  items: controller.banks
                      .map((b) => DropdownMenuItem<String>(
                            value: b['code'].toString(),
                            child: Text('[${b['code']}] ${b['name']}'),
                          ))
                      .toList(),
                  onChanged: (v) => setModalState(() => selectedBank = v),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: dateCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Tanggal Bayar (YYYY-MM-DD)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: amountCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Nominal Bayar (Rp)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: notesCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Catatan (Opsional)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                Obx(() => ElevatedButton(
                      onPressed: controller.isSubmitting.value ||
                              selectedBank == null
                          ? null
                          : () => controller.recordPayment(
                                saleId: controller.toInt(inv['id']),
                                paymentDate: dateCtrl.text.trim(),
                                paymentAccountCode: selectedBank!,
                                amount:
                                    double.tryParse(amountCtrl.text.trim()) ??
                                        remaining,
                                paymentType: payType,
                                notes: notesCtrl.text.trim(),
                              ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade600,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: Text(controller.isSubmitting.value
                          ? 'Memproses...'
                          : 'Simpan Pembayaran'),
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ==================== BOTTOM SHEET: BUAT SURAT JALAN MULTI-INVOICE ====================
  void _showCreateDeliverySheet(BuildContext context, bool isDark) {
    final sheetBg = isDark ? const Color(0xFF1E293B) : Colors.white;
    final dateCtrl = TextEditingController(text: _todayIso());
    final driverCtrl = TextEditingController();
    final notesCtrl = TextEditingController();

    // Kumpulkan pelanggan unik yang memiliki invoice eligible
    final Map<int, String> eligibleCustomers = {};
    for (final inv in controller.eligibleInvoices) {
      final cid = controller.toInt(inv['contact_id']);
      final cname = ((inv['contact'] as Map?)?['name'] ?? 'Customer #$cid')
          .toString();
      if (cid > 0) eligibleCustomers[cid] = cname;
    }

    int? selectedCustomerId =
        eligibleCustomers.isNotEmpty ? eligibleCustomers.keys.first : null;
    final Map<int, int> qtyBySaleItemId = {};

    Get.bottomSheet(
      isScrollControlled: true,
      backgroundColor: sheetBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      StatefulBuilder(
        builder: (ctx, setModalState) {
          final custInvoices = controller.eligibleInvoices
              .where((inv) =>
                  controller.toInt(inv['contact_id']) == selectedCustomerId)
              .toList();

          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
              left: 16,
              right: 16,
              top: 16,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Buat Surat Jalan (Multi-Invoice / Parsial)',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  if (eligibleCustomers.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Text(
                        'Tidak ada Invoice yang memiliki sisa barang untuk dikirim.',
                        textAlign: TextAlign.center,
                      ),
                    )
                  else ...[
                    DropdownButtonFormField<int>(
                      dropdownColor: sheetBg,
                      value: selectedCustomerId,
                      decoration: const InputDecoration(
                        labelText: 'Pilih Pelanggan',
                        border: OutlineInputBorder(),
                      ),
                      items: eligibleCustomers.entries
                          .map((e) => DropdownMenuItem<int>(
                                value: e.key,
                                child: Text(e.value),
                              ))
                          .toList(),
                      onChanged: (v) {
                        setModalState(() {
                          selectedCustomerId = v;
                          qtyBySaleItemId.clear();
                        });
                      },
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: dateCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Tgl Kirim (YYYY-MM-DD)',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: driverCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Supir / Nopol',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ...custInvoices.map((inv) {
                      final saleId = controller.toInt(inv['id']);
                      final items =
                          (inv['items'] is List) ? inv['items'] as List : [];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.teal.shade300),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${inv['reference_no'] ?? 'SO #$saleId'} (${inv['payment_status'] ?? '-'})',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF0D9488)),
                            ),
                            const SizedBox(height: 6),
                            ...items.map((raw) {
                              final it = raw as Map;
                              final itemId = controller.toInt(it['id']);
                              final maxRem = controller.toInt(it['quantity']) -
                                  controller.toInt(it['delivered_qty']);
                              if (maxRem <= 0) return const SizedBox.shrink();
                              final prod = it['product'] as Map?;
                              final currentVal = qtyBySaleItemId[itemId] ?? 0;

                              return Padding(
                                padding: const EdgeInsets.only(bottom: 6),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        '${prod?['name'] ?? it['product_sku']}\nSisa: $maxRem ${prod?['unit'] ?? 'Unit'}',
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 86,
                                      child: TextFormField(
                                        key: ValueKey('sj_$itemId'),
                                        initialValue: currentVal.toString(),
                                        keyboardType: TextInputType.number,
                                        textAlign: TextAlign.center,
                                        decoration: const InputDecoration(
                                          labelText: 'Kirim',
                                          isDense: true,
                                          border: OutlineInputBorder(),
                                        ),
                                        onChanged: (v) {
                                          final parsed =
                                              (int.tryParse(v) ?? 0)
                                                  .clamp(0, maxRem);
                                          setModalState(() =>
                                              qtyBySaleItemId[itemId] = parsed);
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                          ],
                        ),
                      );
                    }),
                    TextField(
                      controller: notesCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Catatan Surat Jalan (Opsional)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Obx(() => ElevatedButton(
                          onPressed: controller.isSubmitting.value ||
                                  selectedCustomerId == null
                              ? null
                              : () {
                                  final List<JsonMap> payloadItems = [];
                                  for (final inv in custInvoices) {
                                    final sId = controller.toInt(inv['id']);
                                    final items = (inv['items'] is List)
                                        ? inv['items'] as List
                                        : [];
                                    for (final raw in items) {
                                      final itemId =
                                          controller.toInt((raw as Map)['id']);
                                      final qty = qtyBySaleItemId[itemId] ?? 0;
                                      if (qty > 0) {
                                        payloadItems.add({
                                          'sale_id': sId,
                                          'sale_item_id': itemId,
                                          'quantity': qty,
                                        });
                                      }
                                    }
                                  }
                                  if (payloadItems.isEmpty) {
                                    Get.snackbar(
                                      'Validasi',
                                      'Masukkan minimal 1 kuantitas barang yang akan dikirim.',
                                      backgroundColor: Colors.amber.shade100,
                                      colorText: Colors.amber.shade900,
                                    );
                                    return;
                                  }
                                  controller.createDelivery(
                                    contactId: selectedCustomerId!,
                                    deliveryDate: dateCtrl.text.trim(),
                                    driverInfo: driverCtrl.text.trim(),
                                    notes: notesCtrl.text.trim(),
                                    items: payloadItems,
                                  );
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0D9488),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          child: Text(controller.isSubmitting.value
                              ? 'Memproses...'
                              : 'Buat Surat Jalan'),
                        )),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ==================== BOTTOM SHEET: RETUR SURAT JALAN ====================
  void _showReturnDeliverySheet(
    BuildContext context,
    bool isDark,
    JsonMap delivery,
  ) {
    final sheetBg = isDark ? const Color(0xFF1E293B) : Colors.white;
    final reasonCtrl = TextEditingController();
    int? selectedWh = controller.warehouses.isNotEmpty
        ? controller.toInt(controller.warehouses.first['id'])
        : null;

    Get.bottomSheet(
      isScrollControlled: true,
      backgroundColor: sheetBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
            left: 16,
            right: 16,
            top: 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Retur ${delivery['sj_number'] ?? ''}',
                style:
                    const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                dropdownColor: sheetBg,
                value: selectedWh,
                decoration: const InputDecoration(
                  labelText: 'Gudang Tujuan Pengembalian Stok',
                  border: OutlineInputBorder(),
                ),
                items: controller.warehouses
                    .map((w) => DropdownMenuItem<int>(
                          value: controller.toInt(w['id']),
                          child: Text((w['name'] ?? '-').toString()),
                        ))
                    .toList(),
                onChanged: (v) => setModalState(() => selectedWh = v),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: reasonCtrl,
                decoration: const InputDecoration(
                  labelText: 'Alasan Retur',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              Obx(() => ElevatedButton(
                    onPressed: controller.isSubmitting.value ||
                            selectedWh == null
                        ? null
                        : () {
                            if (reasonCtrl.text.trim().isEmpty) {
                              Get.snackbar(
                                'Validasi',
                                'Alasan retur wajib diisi.',
                                backgroundColor: Colors.amber.shade100,
                                colorText: Colors.amber.shade900,
                              );
                              return;
                            }
                            controller.returnDelivery(
                              deliveryId: controller.toInt(delivery['id']),
                              warehouseId: selectedWh!,
                              reason: reasonCtrl.text.trim(),
                            );
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade600,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text(controller.isSubmitting.value
                        ? 'Memproses...'
                        : 'Konfirmasi Retur'),
                  )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statusPill(String status, bool isDark) {
    Color color = Colors.blue;
    if (status == 'Selesai' ||
        status == 'Terkirim' ||
        status == 'Terkirim Penuh') {
      color = Colors.green;
    } else if (status == 'Diretur' || status == 'Ditolak') {
      color = Colors.red;
    } else if (status == 'Menunggu Persetujuan' ||
        status == 'Dikirim Sebagian') {
      color = Colors.amber.shade700;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(isDark ? 0.25 : 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }
}