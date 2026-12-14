// class StockAdjustment {
//   final String date;
//   final String type;
//   final String productSku;
//   final String productName;
//   final String productUnit;
//   final String warehouseName;
//   final int quantity;
//   final String reason;

//   StockAdjustment({
//     required this.date,
//     required this.type,
//     required this.productSku,
//     required this.productName,
//     required this.productUnit,
//     required this.warehouseName,
//     required this.quantity,
//     required this.reason,
//   });

//   // Helper praktis untuk UI
//   bool get isAdd => type == 'Penambahan';
//   bool get isTransfer => reason.contains('[MUTASI');

//   factory StockAdjustment.fromJson(Map<String, dynamic> json) {
//     final product = json['product'];
//     final warehouse = json['warehouse'];

//     return StockAdjustment(
//       date: json['date']?.toString() ?? '-',
//       type: json['type']?.toString() ?? '',
//       productSku: json['product_sku']?.toString() ?? '-',
//       productName: product != null
//           ? (product['name']?.toString() ?? 'Produk Dihapus')
//           : 'Produk Dihapus',
//       productUnit: product != null ? (product['unit']?.toString() ?? '') : '',
//       warehouseName: warehouse != null
//           ? (warehouse['name']?.toString() ?? 'Gudang Utama')
//           : 'Gudang Utama',
//       quantity: int.tryParse(json['quantity']?.toString() ?? '0') ?? 0,
//       reason: json['reason']?.toString() ?? '-',
//     );
//   }
// }

// class Warehouse {
//   final int id;
//   final String code;
//   final String name;

//   Warehouse({
//     required this.id,
//     required this.code,
//     required this.name,
//   });

//   factory Warehouse.fromJson(Map<String, dynamic> json) {
//     return Warehouse(
//       id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
//       code: json['code']?.toString() ?? '-',
//       name: json['name']?.toString() ?? '-',
//     );
//   }
// }

// class InventoryProductOption {
//   final String sku;
//   final String name;

//   InventoryProductOption({
//     required this.sku,
//     required this.name,
//   });

//   factory InventoryProductOption.fromJson(Map<String, dynamic> json) {
//     return InventoryProductOption(
//       sku: json['sku']?.toString() ?? '-',
//       name: json['name']?.toString() ?? '-',
//     );
//   }
// }

// class StockAdjustment {
//   final String date;
//   final String type;
//   final String productSku;
//   final String productName;
//   final String productUnit;
//   final String warehouseName;
//   final int quantity;
//   final String reason;
//   final bool isPendingSync;

//   StockAdjustment({
//     required this.date,
//     required this.type,
//     required this.productSku,
//     required this.productName,
//     required this.productUnit,
//     required this.warehouseName,
//     required this.quantity,
//     required this.reason,
//     this.isPendingSync = false,
//   });

//   bool get isAdd => type == 'Penambahan';
//   bool get isTransfer => reason.contains('[MUTASI');

//   factory StockAdjustment.fromJson(Map<String, dynamic> json) {
//     final product = json['product'];
//     final warehouse = json['warehouse'];

//     return StockAdjustment(
//       date: json['date']?.toString() ?? '-',
//       type: json['type']?.toString() ?? '',
//       productSku: json['product_sku']?.toString() ?? '-',
//       productName: product != null
//           ? (product['name']?.toString() ?? 'Produk Dihapus')
//           : 'Produk Dihapus',
//       productUnit: product != null ? (product['unit']?.toString() ?? '') : '',
//       warehouseName: warehouse != null
//           ? (warehouse['name']?.toString() ?? 'Gudang Utama')
//           : 'Gudang Utama',
//       quantity: int.tryParse(json['quantity']?.toString() ?? '0') ?? 0,
//       reason: json['reason']?.toString() ?? '-',
//       isPendingSync: json['is_pending_sync'] == true,
//     );
//   }
// }

// class Warehouse {
//   final int id;
//   final String code;
//   final String name;

//   Warehouse({
//     required this.id,
//     required this.code,
//     required this.name,
//   });

//   factory Warehouse.fromJson(Map<String, dynamic> json) {
//     return Warehouse(
//       id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
//       code: json['code']?.toString() ?? '-',
//       name: json['name']?.toString() ?? '-',
//     );
//   }
// }

// class InventoryProductOption {
//   final String sku;
//   final String name;

//   InventoryProductOption({
//     required this.sku,
//     required this.name,
//   });

//   factory InventoryProductOption.fromJson(Map<String, dynamic> json) {
//     return InventoryProductOption(
//       sku: json['sku']?.toString() ?? '-',
//       name: json['name']?.toString() ?? '-',
//     );
//   }
// }

// lib/models/inventory.dart

class StockAdjustment {
  final int id;
  final int warehouseId;
  final String date;
  final String type;
  final String productSku;
  final String productName;
  final String productUnit;
  final String warehouseName;
  final int quantity;
  final double totalValue;
  final String purpose;
  final String status;
  final String reason;
  final String? evidencePhotoUrl;
  final bool isPendingSync;

  StockAdjustment({
    this.id = 0,
    this.warehouseId = 0,
    required this.date,
    required this.type,
    required this.productSku,
    required this.productName,
    required this.productUnit,
    required this.warehouseName,
    required this.quantity,
    this.totalValue = 0,
    this.purpose = '',
    this.status = 'Approved',
    required this.reason,
    this.evidencePhotoUrl,
    this.isPendingSync = false,
  });

  bool get isAdd => type == 'Penambahan';
  bool get isTransfer => reason.contains('[MUTASI');
  bool get isWaitingApproval => status == 'Menunggu Approval';

  factory StockAdjustment.fromJson(Map<String, dynamic> json) {
    final product = json['product'];
    final warehouse = json['warehouse'];

    return StockAdjustment(
      id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      warehouseId: int.tryParse(json['warehouse_id']?.toString() ?? '0') ?? 0,
      date: json['date']?.toString() ?? '-',
      type: json['type']?.toString() ?? '',
      productSku: json['product_sku']?.toString() ?? '-',
      productName: product != null
          ? (product['name']?.toString() ?? 'Produk Dihapus')
          : 'Produk Dihapus',
      productUnit: product != null ? (product['unit']?.toString() ?? '') : '',
      warehouseName: warehouse != null
          ? (warehouse['name']?.toString() ?? 'Gudang Utama')
          : 'Gudang Utama',
      quantity: int.tryParse(json['quantity']?.toString() ?? '0') ?? 0,
      totalValue: double.tryParse(json['total_value']?.toString() ?? '0') ?? 0,
      purpose: json['purpose']?.toString() ?? '',
      status: json['status']?.toString() ?? 'Approved',
      reason: json['reason']?.toString() ?? '-',
      evidencePhotoUrl: json['evidence_photo_url']?.toString(),
      isPendingSync: json['is_pending_sync'] == true,
    );
  }
}

class Warehouse {
  final int id;
  final String code;
  final String name;

  Warehouse({
    required this.id,
    required this.code,
    required this.name,
  });

  factory Warehouse.fromJson(Map<String, dynamic> json) {
    return Warehouse(
      id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      code: json['code']?.toString() ?? '-',
      name: json['name']?.toString() ?? '-',
    );
  }
}

class InventoryProductOption {
  final String sku;
  final String name;
  final String unit;
  final double hpp;

  InventoryProductOption({
    required this.sku,
    required this.name,
    this.unit = 'Unit',
    this.hpp = 0,
  });

  factory InventoryProductOption.fromJson(Map<String, dynamic> json) {
    return InventoryProductOption(
      sku: json['sku']?.toString() ?? '-',
      name: json['name']?.toString() ?? '-',
      unit: json['unit']?.toString() ?? 'Unit',
      hpp: double.tryParse(json['hpp']?.toString() ?? '0') ?? 0,
    );
  }
}

class SupplierOption {
  final int id;
  final String name;

  SupplierOption({
    required this.id,
    required this.name,
  });

  factory SupplierOption.fromJson(Map<String, dynamic> json) {
    return SupplierOption(
      id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      name: json['name']?.toString() ?? '-',
    );
  }
}

class CurrentStockInfo {
  final int stock;
  final String unit;
  final double hpp;

  CurrentStockInfo({
    this.stock = 0,
    this.unit = 'Unit',
    this.hpp = 0,
  });

  factory CurrentStockInfo.fromJson(Map<String, dynamic> json) {
    return CurrentStockInfo(
      stock: int.tryParse(json['stock']?.toString() ?? '0') ?? 0,
      unit: json['unit']?.toString() ?? 'Unit',
      hpp: double.tryParse(json['hpp']?.toString() ?? '0') ?? 0,
    );
  }
}