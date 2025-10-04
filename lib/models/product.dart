class Product {
  final String id;
  final String name;
  final String description;
  final String? imageUrl;
  final double price25cm;
  final double price30cm;
  final double price35cm;
  final bool isAvailable;
  final int sortOrder;

  Product({
    required this.id,
    required this.name,
    required this.description,
    this.imageUrl,
    required this.price25cm,
    required this.price30cm,
    required this.price35cm,
    this.isAvailable = true,
    this.sortOrder = 0,
  });

  double getPriceBySize(String size) {
    switch (size) {
      case '25':
        return price25cm;
      case '30':
        return price30cm;
      case '35':
        return price35cm;
      default:
        return price25cm;
    }
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      imageUrl: json['image_url'] as String?,
      price25cm: (json['price_25cm'] as num).toDouble(),
      price30cm: (json['price_30cm'] as num).toDouble(),
      price35cm: (json['price_35cm'] as num).toDouble(),
      isAvailable: json['is_available'] as bool? ?? true,
      sortOrder: json['sort_order'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'image_url': imageUrl,
      'price_25cm': price25cm,
      'price_30cm': price30cm,
      'price_35cm': price35cm,
      'is_available': isAvailable,
      'sort_order': sortOrder,
    };
  }

  Product copyWith({
    String? id,
    String? name,
    String? description,
    String? imageUrl,
    double? price25cm,
    double? price30cm,
    double? price35cm,
    bool? isAvailable,
    int? sortOrder,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      price25cm: price25cm ?? this.price25cm,
      price30cm: price30cm ?? this.price30cm,
      price35cm: price35cm ?? this.price35cm,
      isAvailable: isAvailable ?? this.isAvailable,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }
}
