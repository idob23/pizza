import 'package:flutter/foundation.dart';
import '../models/order.dart';
import '../models/cart_item.dart';

class OrderProvider with ChangeNotifier {
  List<Order> _orders = [];
  Order? _currentOrder;
  bool _isLoading = false;
  String? _error;

  List<Order> get orders => _orders;
  Order? get currentOrder => _currentOrder;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Создать новый заказ
  Future<Order?> createOrder({
    required List<CartItem> items,
    required String deliveryType,
    String? deliveryAddress,
    required String paymentMethod,
    bool isLoyaltyFree = false,
    String? comment,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // TODO: Вызов API для создания заказа
      // final response = await _apiClient.post('/orders', {
      //   'items': items.map((item) => item.toOrderJson()).toList(),
      //   'delivery_type': deliveryType,
      //   'delivery_address': deliveryAddress,
      //   'payment_method': paymentMethod,
      //   'is_loyalty_free': isLoyaltyFree,
      //   'comment': comment,
      // });
      // final order = Order.fromJson(response);

      // Временная имитация
      await Future.delayed(const Duration(seconds: 1));

      final subtotal = items.fold(0.0, (sum, item) => sum + item.total);
      final deliveryCost = deliveryType == 'delivery' ? 150.0 : 0.0;

      final order = Order(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        orderNumber: 'ORD${DateTime.now().millisecondsSinceEpoch % 10000}',
        userId: '1', // TODO: Получить из AuthProvider
        status: 'new',
        deliveryType: deliveryType,
        deliveryAddress: deliveryAddress,
        paymentMethod: paymentMethod,
        items: items,
        subtotal: subtotal,
        deliveryCost: deliveryCost,
        totalAmount: subtotal + deliveryCost,
        isLoyaltyFree: isLoyaltyFree,
        comment: comment,
        createdAt: DateTime.now(),
      );

      _currentOrder = order;
      _orders.insert(0, order);

      _isLoading = false;
      notifyListeners();
      return order;
    } catch (e) {
      _error = 'Ошибка создания заказа: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return null;
    }
  }

  // Загрузить историю заказов
  Future<void> fetchOrders() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // TODO: Вызов API для получения заказов
      // final response = await _apiClient.get('/orders/my');
      // _orders = (response as List)
      //     .map((json) => Order.fromJson(json))
      //     .toList();

      await Future.delayed(const Duration(seconds: 1));

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Ошибка загрузки заказов: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
    }
  }

  // Получить заказ по ID
  Future<Order?> fetchOrderById(String orderId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // TODO: Вызов API
      // final response = await _apiClient.get('/orders/$orderId');
      // final order = Order.fromJson(response);

      await Future.delayed(const Duration(seconds: 1));

      _isLoading = false;
      notifyListeners();
      return null;
    } catch (e) {
      _error = 'Ошибка загрузки заказа: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return null;
    }
  }

  // Отменить заказ
  Future<bool> cancelOrder(String orderId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // TODO: Вызов API
      // await _apiClient.post('/orders/$orderId/cancel');

      await Future.delayed(const Duration(seconds: 1));

      // Обновляем локальный список
      final index = _orders.indexWhere((o) => o.id == orderId);
      if (index >= 0) {
        _orders[index] = _orders[index].copyWith(status: 'cancelled');
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Ошибка отмены заказа: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Обновить статус заказа (для WebSocket)
  void updateOrderStatus(String orderId, String newStatus) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index >= 0) {
      _orders[index] = _orders[index].copyWith(status: newStatus);

      if (_currentOrder?.id == orderId) {
        _currentOrder = _currentOrder!.copyWith(status: newStatus);
      }

      notifyListeners();
    }
  }

  // Очистка текущего заказа
  void clearCurrentOrder() {
    _currentOrder = null;
    notifyListeners();
  }

  // Очистка ошибки
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
