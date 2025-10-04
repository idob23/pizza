import 'product.dart';

class CartItem {
  final Product product;
  final String size;
  final int quantity;

  CartItem({
    required this.product,
    required this.size,
    this.quantity = 1,
  });

  double get price => product.getPriceBySize(size);
  double get total => price * quantity;
  String get sizeLabel => '$size см';

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      product: Product.fromJson(json['product'] as Map<String, dynamic>),
      size: json['size'] as String,
      quantity: json['quantity'] as int? ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product': product.toJson(),
      'size': size,
      'quantity': quantity,
    };
  }

  Map<String, dynamic> toOrderJson() {
    return {
      'product_id': product.id,
      'size': size,
      'quantity': quantity,
      'price': price,
      'total': total,
    };
  }

  CartItem copyWith({
    Product? product,
    String? size,
    int? quantity,
  }) {
    return CartItem(
      product: product ?? this.product,
      size: size ?? this.size,
      quantity: quantity ?? this.quantity,
    );
  }

  String get key => '${product.id}_$size';
}
