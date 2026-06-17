class Product {
  final int id;
  final String name;
  final double price;
  final String imageUrl;
  final int stock;

  Product({
    required this.id,
    required this.name,
    required this.price,
    this.imageUrl = '',
    required this.stock,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'imageUrl': imageUrl,
      'stock': stock,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as int,
      name: (map['name'] ?? '') as String,
      price: (map['price'] ?? 0) is num ? (map['price'] as num).toDouble() : 0.0,
      imageUrl: (map['imageUrl'] ?? '') as String,
      stock: (map['stock'] ?? 0) as int,
    );
  }
}

