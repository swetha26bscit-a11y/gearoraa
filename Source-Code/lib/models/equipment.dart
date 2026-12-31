class Equipment {
  final int id;
  final String name;
  final String sku;
  final String category;
  final String brand;
  final String location;
  final int qty;
  final double price;

  const Equipment({
    required this.id,
    required this.name,
    required this.sku,
    required this.category,
    required this.brand,
    required this.location,
    required this.qty,
    required this.price,
  });

  String get statusLabel {
    if (qty <= 0) return 'Out of Stock';
    if (qty <= 5) return 'Low Stock';
    return 'In Stock';
  }

  StockStatus get status {
    if (qty <= 0) return StockStatus.outOfStock;
    if (qty <= 5) return StockStatus.lowStock;
    return StockStatus.inStock;
  }
}

enum StockStatus { inStock, lowStock, outOfStock }
