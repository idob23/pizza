import 'cart_item.dart';

class Order {
  final String id;
  final String orderNumber;
  final String userId;
  final String status;
  final String deliveryType;
  final String? deliveryAddress;
  final String paymentMethod;
  final String paymentStatus;
  final String? tochkaPaymentId;
  final List<CartItem> items;
  final double subtotal;
  final double deliveryCost;
  final double totalAmount;
  final bool isLoyaltyFree;
  final String? comment;
  final DateTime createdAt;
  final DateTime? confirmedAt;
  final DateTime? completedAt;

  Order({
    required this.id,
    required this.orderNumber,
    required this.userId,
    this.status = 'new',
    required this.deliveryType,
    this.deliveryAddress,
    required this.paymentMethod,
    this.paymentStatus = 'pending',
    this.tochkaPaymentId,
    required this.items,
    required this.subtotal,
    required this.deliveryCost,
    required this.totalAmount,
    this.isLoyaltyFree = false,
    this.comment,
    required this.createdAt,
    this.confirmedAt,
    this.completedAt,
  });

  String get statusLabel {
    switch (status) {
      case 'new':
        return 'Новый';
      case 'confirmed':
        return 'Подтвержден';
      case 'preparing':
        return 'Готовится';
      case 'ready':
        return 'Готов';
      case 'delivering':
        return 'Доставляется';
      case 'completed':
        return 'Завершен';
      case 'cancelled':
        return 'Отменен';
      default:
        return 'Неизвестно';
    }
  }

  String get deliveryTypeLabel =>
      deliveryType == 'delivery' ? 'Доставка' : 'Самовывоз';
  String get paymentMethodLabel =>
      paymentMethod == 'cash' ? 'Наличные' : 'Картой онлайн';
  bool get canBeCancelled => status == 'new' || status == 'confirmed';

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String,
      orderNumber: json['order_number'] as String,
      userId: json['user_id'] as String,
      status: json['status'] as String? ?? 'new',
      deliveryType: json['delivery_type'] as String,
      deliveryAddress: json['delivery_address'] as String?,
      paymentMethod: json['payment_method'] as String,
      paymentStatus: json['payment_status'] as String? ?? 'pending',
      tochkaPaymentId: json['tochka_payment_id'] as String?,
      items: (json['items'] as List<dynamic>)
          .map((item) => CartItem.fromJson(item as Map<String, dynamic>))
          .toList(),
      subtotal: (json['subtotal'] as num).toDouble(),
      deliveryCost: (json['delivery_cost'] as num).toDouble(),
      totalAmount: (json['total_amount'] as num).toDouble(),
      isLoyaltyFree: json['is_loyalty_free'] as bool? ?? false,
      comment: json['comment'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      confirmedAt: json['confirmed_at'] != null
          ? DateTime.parse(json['confirmed_at'] as String)
          : null,
      completedAt: json['completed_at'] != null
          ? DateTime.parse(json['completed_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'order_number': orderNumber,
      'user_id': userId,
      'status': status,
      'delivery_type': deliveryType,
      'delivery_address': deliveryAddress,
      'payment_method': paymentMethod,
      'payment_status': paymentStatus,
      'tochka_payment_id': tochkaPaymentId,
      'items': items.map((item) => item.toOrderJson()).toList(),
      'subtotal': subtotal,
      'delivery_cost': deliveryCost,
      'total_amount': totalAmount,
      'is_loyalty_free': isLoyaltyFree,
      'comment': comment,
      'created_at': createdAt.toIso8601String(),
      'confirmed_at': confirmedAt?.toIso8601String(),
      'completed_at': completedAt?.toIso8601String(),
    };
  }

  Order copyWith({
    String? id,
    String? orderNumber,
    String? userId,
    String? status,
    String? deliveryType,
    String? deliveryAddress,
    String? paymentMethod,
    String? paymentStatus,
    String? tochkaPaymentId,
    List<CartItem>? items,
    double? subtotal,
    double? deliveryCost,
    double? totalAmount,
    bool? isLoyaltyFree,
    String? comment,
    DateTime? createdAt,
    DateTime? confirmedAt,
    DateTime? completedAt,
  }) {
    return Order(
      id: id ?? this.id,
      orderNumber: orderNumber ?? this.orderNumber,
      userId: userId ?? this.userId,
      status: status ?? this.status,
      deliveryType: deliveryType ?? this.deliveryType,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      tochkaPaymentId: tochkaPaymentId ?? this.tochkaPaymentId,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      deliveryCost: deliveryCost ?? this.deliveryCost,
      totalAmount: totalAmount ?? this.totalAmount,
      isLoyaltyFree: isLoyaltyFree ?? this.isLoyaltyFree,
      comment: comment ?? this.comment,
      createdAt: createdAt ?? this.createdAt,
      confirmedAt: confirmedAt ?? this.confirmedAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  String toString() {
    return 'Order(orderNumber: $orderNumber, status: $status, total: $totalAmount)';
  }
}
