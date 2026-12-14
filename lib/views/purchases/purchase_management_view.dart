// lib/views/purchases/purchase_management_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/purchase_controller.dart';

class PurchaseManagementView extends StatefulWidget {
  const PurchaseManagementView({super.key});

  @override
  State<PurchaseManagementView> createState() => _PurchaseManagementViewState();
}

class _PurchaseManagementViewState extends State<PurchaseManagementView>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late final PurchaseController controller;
  final TextEditingController _searchCtrl = TextEditingController();

  static const Color _accentColor = Color(0xFFEA580C);

  static const _statusOptions = [
    '',
    'Penawaran',
    'Menunggu Persetujuan',
    'Pesanan',
    'Pengiriman',
    'Dibayar Sebagian',
    'Tagihan',
    'Diretur',
    'Ditolak',
  ];

  @override
  void initState() {
    super.initState();
    controller = Get.put(PurchaseController());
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
          'purchase_mgmt_title'.tr,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        backgroundColor: isDark ? const Color(0xFF1E293B) : _accentColor,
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
            Tab(text: 'purchase_tab_orders'.tr),
            Tab(text: 'purchase_tab_receive'.tr),
            Tab(text: 'purchase_tab_bills'.tr),
            Tab(text: 'purchase_tab_aging'.tr),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildOrdersTab(context, isDark, cardColor, borderColor, textPrimary,
              textSecondary),
          _buildDeliveriesTab(context, isDark, cardColor, borderColor,
              textPrimary, textSecondary),
          _buildBillsTab(context, isDark, cardColor, borderColor, textPrimary,
              textSecondary),
          _buildAgingTab(context, isDark, cardColor, borderColor, textPrimary,
              textSecondary),
        ],
      ),
      floatingActionButton: _tabController.index == 0
          ? FloatingActionButton.extended(
              onPressed: () => _showCreatePurchaseSheet(context, isDark),
              backgroundColor: _accentColor,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add),
              label: Text(
                'purchase_new_order'.tr,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            )
          : null,
    );
  }

  // ==================== TAB 1: PESANAN & RFQ ====================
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
                  hintText: 'purchase_search_hint'.tr,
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
                        selectedColor: _accentColor,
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
            if (controller.isLoadingOrders.value &&
                controller.purchases.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
            final list = controller.filteredPurchases;
            if (list.isEmpty) {
              return Center(
                child: Text('purchase_empty'.tr,
                    style: TextStyle(color: textSecondary)),
              );
            }
            return RefreshIndicator(
              onRefresh: () => controller.fetchOrders(force: true),
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
                itemCount: list.length,
                itemBuilder: (_, i) {
                  final p = list[i];
                  final id = controller.toInt(p['id']);
                  final status = (p['status'] ?? '').toString();
                  final supName =
                      ((p['contact'] as Map?)?['name'] ?? '-').toString();
                  final total = controller.toDouble(p['total']);
                  final paid = controller.toDouble(p['paid_amount']);
                  final items = (p['items'] is List) ? p['items'] as List : [];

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
                                  (p['reference_no'] ?? 'PO #$id').toString(),
                                  style: const TextStyle(
                                    fontFamily: 'monospace',
                                    fontWeight: FontWeight.bold,
                                    color: _accentColor,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                              _statusPill(status, isDark),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            supName,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${p['date'] ?? '-'}  •  JT: ${p['due_date'] ?? '-'}  •  ${items.length} item',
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
                                    Text('Terbayar',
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
                                      label: const Text('Konversi ke PO'),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: _accentColor,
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

  // ==================== TAB 2: PENERIMAAN BARANG & RETUR ====================
  Widget _buildDeliveriesTab(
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
            final mode = controller.deliveryFilter.value;
            return Row(
              children: [
                Expanded(
                  child: ChoiceChip(
                    label: Text(
                      'Siap Diterima (${controller.pendingOrders.length})',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: mode == 'pending' ? Colors.white : textPrimary,
                      ),
                    ),
                    selected: mode == 'pending',
                    selectedColor: Colors.blue.shade600,
                    onSelected: (_) =>
                        controller.deliveryFilter.value = 'pending',
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ChoiceChip(
                    label: Text(
                      'Sudah Masuk (${controller.receivedDeliveries.length})',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: mode == 'received' ? Colors.white : textPrimary,
                      ),
                    ),
                    selected: mode == 'received',
                    selectedColor: Colors.teal.shade600,
                    onSelected: (_) =>
                        controller.deliveryFilter.value = 'received',
                  ),
                ),
              ],
            );
          }),
        ),
        Expanded(
          child: Obx(() {
            if (controller.isLoadingDeliveries.value &&
                controller.pendingOrders.isEmpty &&
                controller.receivedDeliveries.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
            final isPending = controller.deliveryFilter.value == 'pending';
            final list = isPending
                ? controller.pendingOrders
                : controller.receivedDeliveries;

            if (list.isEmpty) {
              return Center(
                child: Text('purchase_deliveries_empty'.tr,
                    style: TextStyle(color: textSecondary)),
              );
            }

            return RefreshIndicator(
              onRefresh: () => controller.fetchDeliveries(force: true),
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: list.length,
                itemBuilder: (_, i) {
                  final po = list[i];
                  final id = controller.toInt(po['id']);
                  final supName =
                      ((po['contact'] as Map?)?['name'] ?? '-').toString();
                  final total = controller.toDouble(po['total']);
                  final items =
                      (po['items'] is List) ? po['items'] as List : [];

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
                                (po['reference_no'] ?? 'PO #$id').toString(),
                                style: const TextStyle(
                                  fontFamily: 'monospace',
                                  fontWeight: FontWeight.bold,
                                  color: _accentColor,
                                ),
                              ),
                              _statusPill(
                                  isPending ? 'Pesanan' : 'Pengiriman', isDark),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(supName,
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                  color: textPrimary)),
                          Text(
                            'Tanggal: ${po['date'] ?? '-'} • ${controller.formatRupiah(total)}',
                            style:
                                TextStyle(fontSize: 12, color: textSecondary),
                          ),
                          Divider(height: 18, color: borderColor),
                          ...items.map((raw) {
                            final it = raw as Map;
                            final prod = it['product'] as Map?;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      '• ${prod?['name'] ?? it['product_sku']}',
                                      style: TextStyle(
                                          fontSize: 12, color: textPrimary),
                                    ),
                                  ),
                                  Text(
                                    '${it['quantity']} ${prod?['unit'] ?? 'Unit'}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: _accentColor,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                          const SizedBox(height: 12),
                          if (isPending)
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: () =>
                                    _showReceiveSheet(context, isDark, po),
                                icon: const Icon(Icons.warehouse_rounded,
                                    size: 17),
                                label: const Text('Terima Barang ke Gudang'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.teal.shade600,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            )
                          else
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                onPressed: () =>
                                    _showReturnSheet(context, isDark, po),
                                icon: const Icon(Icons.undo_rounded,
                                    size: 16, color: Colors.red),
                                label: const Text(
                                  'Retur Pembelian (Debit Note)',
                                  style: TextStyle(color: Colors.red),
                                ),
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(color: Colors.red),
                                ),
                              ),
                            ),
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

  // ==================== TAB 3: TAGIHAN & BAYAR HUTANG ====================
  Widget _buildBillsTab(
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
            final mode = controller.billFilter.value;
            return Row(
              children: [
                Expanded(
                  child: ChoiceChip(
                    label: Text(
                      'Belum Lunas (${controller.unpaidBills.length})',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: mode == 'unpaid' ? Colors.white : textPrimary,
                      ),
                    ),
                    selected: mode == 'unpaid',
                    selectedColor: Colors.orange.shade700,
                    onSelected: (_) => controller.billFilter.value = 'unpaid',
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ChoiceChip(
                    label: Text(
                      'Lunas (${controller.paidBills.length})',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: mode == 'paid' ? Colors.white : textPrimary,
                      ),
                    ),
                    selected: mode == 'paid',
                    selectedColor: Colors.green.shade600,
                    onSelected: (_) => controller.billFilter.value = 'paid',
                  ),
                ),
              ],
            );
          }),
        ),
        Expanded(
          child: Obx(() {
            if (controller.isLoadingBills.value &&
                controller.unpaidBills.isEmpty &&
                controller.paidBills.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
            final list = controller.billFilter.value == 'unpaid'
                ? controller.unpaidBills
                : controller.paidBills;

            if (list.isEmpty) {
              return Center(
                child: Text('purchase_bills_empty'.tr,
                    style: TextStyle(color: textSecondary)),
              );
            }

            return RefreshIndicator(
              onRefresh: () => controller.fetchBills(force: true),
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: list.length,
                itemBuilder: (_, i) {
                  final bill = list[i];
                  final id = controller.toInt(bill['id']);
                  final total = controller.toDouble(bill['total']);
                  final paid = controller.toDouble(bill['paid_amount']);
                  final remaining = (total - paid).clamp(0.0, double.infinity);
                  final supName =
                      ((bill['contact'] as Map?)?['name'] ?? '-').toString();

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
                                (bill['reference_no'] ?? 'PO #$id').toString(),
                                style: const TextStyle(
                                  fontFamily: 'monospace',
                                  fontWeight: FontWeight.bold,
                                  color: _accentColor,
                                ),
                              ),
                              _statusPill(
                                  (bill['status'] ?? '-').toString(), isDark),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(supName,
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                  color: textPrimary)),
                          Text(
                            'Jatuh Tempo: ${bill['due_date'] ?? '-'}',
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
                                  Text('Sisa Hutang',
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
                                onPressed: () => _showPayBillSheet(
                                    context, isDark, bill, remaining),
                                icon: const Icon(Icons.payments_rounded,
                                    size: 17),
                                label: const Text(
                                    'Bayar Hutang (DP / Cicilan / Lunas)'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _accentColor,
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

  // ==================== TAB 4: AGING HUTANG ====================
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
                  Text('Total Hutang Usaha',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: textSecondary)),
                  Text(
                    controller.formatRupiah(controller.totalHutang.value),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: _accentColor,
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
                  child: Text('Semua hutang supplier telah lunas!',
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
                      (row['supplier'] ?? '-').toString(),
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

  // ==================== BOTTOM SHEET: BUAT PO / RFQ ====================
  void _showCreatePurchaseSheet(BuildContext context, bool isDark) {
    final sheetBg = isDark ? const Color(0xFF1E293B) : Colors.white;
    final dateCtrl = TextEditingController(text: _todayIso());
    final dueCtrl = TextEditingController(text: _todayIso());
    final notesCtrl = TextEditingController();
    int? selectedSupplierId = controller.suppliers.isNotEmpty
        ? controller.toInt(controller.suppliers.first['id'])
        : null;
    String docAction = 'po';

    final List<JsonMap> draftItems = [
      if (controller.products.isNotEmpty)
        {
          'product_sku': controller.products.first['sku'],
          'quantity': 1,
          'price': controller.toDouble(controller.products.first['buy_price']),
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
          for (final it in draftItems) {
            final bruto = (it['quantity'] as int) * (it['price'] as double);
            final dpp = (bruto - (it['discount'] as double)).clamp(0.0, bruto);
            grandTotal += dpp + (dpp * ((it['tax_rate'] as int) / 100));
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
                  const Text('Buat Pembelian (PO / RFQ)',
                      style:
                          TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: ChoiceChip(
                          label: const Text('Pesanan (PO)'),
                          selected: docAction == 'po',
                          onSelected: (_) =>
                              setModalState(() => docAction = 'po'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ChoiceChip(
                          label: const Text('Permintaan (RFQ)'),
                          selected: docAction == 'quotation',
                          onSelected: (_) =>
                              setModalState(() => docAction = 'quotation'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<int>(
                    dropdownColor: sheetBg,
                    value: selectedSupplierId,
                    decoration: const InputDecoration(
                      labelText: 'Pemasok (Supplier)',
                      border: OutlineInputBorder(),
                    ),
                    items: controller.suppliers
                        .map((s) => DropdownMenuItem<int>(
                              value: controller.toInt(s['id']),
                              child: Text((s['name'] ?? '-').toString()),
                            ))
                        .toList(),
                    onChanged: (v) =>
                        setModalState(() => selectedSupplierId = v),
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
                                  draftItems.add({
                                    'product_sku':
                                        controller.products.first['sku'],
                                    'quantity': 1,
                                    'price': controller.toDouble(
                                        controller.products.first['buy_price']),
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
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade400),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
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
                                  items: controller.products
                                      .map((p) => DropdownMenuItem<String>(
                                            value: p['sku'].toString(),
                                            child: Text(
                                              '[${p['sku']}] ${p['name']} (Stok: ${p['total_stock']})',
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ))
                                      .toList(),
                                  onChanged: (sku) {
                                    if (sku == null) return;
                                    final prod = controller.products.firstWhere(
                                      (p) => p['sku'].toString() == sku,
                                      orElse: () => {},
                                    );
                                    setModalState(() {
                                      row['product_sku'] = sku;
                                      row['price'] = controller
                                          .toDouble(prod['buy_price']);
                                    });
                                  },
                                ),
                              ),
                              if (draftItems.length > 1)
                                IconButton(
                                  icon: const Icon(Icons.delete,
                                      color: Colors.red, size: 18),
                                  onPressed: () => setModalState(
                                      () => draftItems.removeAt(idx)),
                                ),
                            ],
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
                                  onChanged: (v) => setModalState(() =>
                                      row['quantity'] =
                                          (int.tryParse(v) ?? 1)
                                              .clamp(1, 999999)),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                flex: 2,
                                child: TextFormField(
                                  key: ValueKey(
                                      'buy_price_${idx}_${row['product_sku']}'),
                                  initialValue: (row['price'] as double)
                                      .round()
                                      .toString(),
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(
                                    labelText: 'Harga Beli (Rp)',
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
                            color: _accentColor),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Obx(() => ElevatedButton(
                        onPressed: controller.isSubmitting.value ||
                                selectedSupplierId == null ||
                                draftItems.isEmpty
                            ? null
                            : () => controller.createPurchase(
                                  date: dateCtrl.text.trim(),
                                  dueDate: dueCtrl.text.trim(),
                                  contactId: selectedSupplierId!,
                                  action: docAction,
                                  notes: notesCtrl.text.trim(),
                                  items: draftItems,
                                ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _accentColor,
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

  // ==================== BOTTOM SHEET: TERIMA BARANG KE GUDANG ====================
  void _showReceiveSheet(
    BuildContext context,
    bool isDark,
    JsonMap po,
  ) {
    final sheetBg = isDark ? const Color(0xFF1E293B) : Colors.white;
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
                'Terima Barang ${po['reference_no'] ?? ''}',
                style:
                    const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Stok, HPP (Moving Average), dan Jurnal Hutang Usaha akan otomatis diperbarui.',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<int>(
                dropdownColor: sheetBg,
                value: selectedWh,
                decoration: const InputDecoration(
                  labelText: 'Pilih Gudang Penyimpanan',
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
              const SizedBox(height: 16),
              Obx(() => ElevatedButton(
                    onPressed: controller.isSubmitting.value ||
                            selectedWh == null
                        ? null
                        : () => controller.receiveOrder(
                              purchaseId: controller.toInt(po['id']),
                              warehouseId: selectedWh!,
                            ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal.shade600,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text(controller.isSubmitting.value
                        ? 'Memproses...'
                        : 'Konfirmasi Terima Barang'),
                  )),
            ],
          ),
        ),
      ),
    );
  }

  // ==================== BOTTOM SHEET: BAYAR HUTANG (DP / CICILAN / LUNAS) ====================
  void _showPayBillSheet(
    BuildContext context,
    bool isDark,
    JsonMap bill,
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
                  'Bayar Hutang ${bill['reference_no'] ?? ''}',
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
                    labelText: 'Bayar Dari Kas / Bank',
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
                          : () => controller.payBill(
                                purchaseId: controller.toInt(bill['id']),
                                paymentDate: dateCtrl.text.trim(),
                                paymentAccountCode: selectedBank!,
                                amount:
                                    double.tryParse(amountCtrl.text.trim()) ??
                                        remaining,
                                paymentType: payType,
                                notes: notesCtrl.text.trim(),
                              ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _accentColor,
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

  // ==================== BOTTOM SHEET: RETUR PEMBELIAN ====================
  void _showReturnSheet(
    BuildContext context,
    bool isDark,
    JsonMap po,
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
                'Retur Pembelian ${po['reference_no'] ?? ''}',
                style:
                    const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                dropdownColor: sheetBg,
                value: selectedWh,
                decoration: const InputDecoration(
                  labelText: 'Gudang Asal Pengambilan Stok Retur',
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
                            controller.returnPurchase(
                              purchaseId: controller.toInt(po['id']),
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
    if (status == 'Tagihan' || status == 'Selesai') {
      color = Colors.green;
    } else if (status == 'Diretur' || status == 'Ditolak') {
      color = Colors.red;
    } else if (status == 'Menunggu Persetujuan' ||
        status == 'Dibayar Sebagian') {
      color = Colors.amber.shade700;
    } else if (status == 'Pengiriman') {
      color = Colors.teal;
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