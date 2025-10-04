import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/cart_item.dart';
import '../models/product.dart';
import '../config/constants.dart';

class CartProvider with ChangeNotifier {
  List<CartItem> _items = [];
  bool _useLoyaltyFree = false;

  List<CartItem> get items => _items;
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);
  bool get isEmpty => _items.isEmpty;
  bool get useLoyaltyFree => _useLoyaltyFree;

  // Общая стоимость товаров
  double get subtotal {
    return _items.fold(0.0, (sum, item) => sum + item.total);
  }

  // Стоимость доставки
  double get deliveryCost {
    // TODO: Получать из настроек или API
    return AppConstants.deliveryCost;
  }

  // Итоговая сумма
  double get total {
    double amount = subtotal;

    // Если используется бесплатная пицца из программы лояльности
    if (_useLoyaltyFree && _items.isNotEmpty) {
      // Вычитаем самую дешевую пиццу
      final minPrice =
          _items.map((item) => item.price).reduce((a, b) => a < b ? a : b);
      amount -= minPrice;
    }

    return amount + deliveryCost;
  }

  // Инициализация - загрузка корзины из SharedPreferences
  Future<void> init() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cartJson = prefs.getString('cart');

      if (cartJson != null) {
        final List<dynamic> decoded = json.decode(cartJson);
        _items = decoded.map((item) => CartItem.fromJson(item)).toList();
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Ошибка загрузки корзины: $e');
    }
  }

  // Сохранение корзины в SharedPreferences
  Future<void> _saveCart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cartJson =
          json.encode(_items.map((item) => item.toJson()).toList());
      await prefs.setString('cart', cartJson);
    } catch (e) {
      debugPrint('Ошибка сохранения корзины: $e');
    }
  }

  // Добавить товар в корзину
  void addItem(Product product, String size, {int quantity = 1}) {
    final existingIndex = _items.indexWhere(
      (item) => item.product.id == product.id && item.size == size,
    );

    if (existingIndex >= 0) {
      // Товар уже есть - увеличиваем количество
      _items[existingIndex] = _items[existingIndex].copyWith(
        quantity: _items[existingIndex].quantity + quantity,
      );
    } else {
      // Добавляем новый товар
      _items.add(CartItem(
        product: product,
        size: size,
        quantity: quantity,
      ));
    }

    _saveCart();
    notifyListeners();
  }

  // Обновить количество товара
  void updateQuantity(String productId, String size, int quantity) {
    final index = _items.indexWhere(
      (item) => item.product.id == productId && item.size == size,
    );

    if (index >= 0) {
      if (quantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index] = _items[index].copyWith(quantity: quantity);
      }

      _saveCart();
      notifyListeners();
    }
  }

  // Удалить товар из корзины
  void removeItem(String productId, String size) {
    _items.removeWhere(
      (item) => item.product.id == productId && item.size == size,
    );

    _saveCart();
    notifyListeners();
  }

  // Очистить корзину
  Future<void> clear() async {
    _items.clear();
    _useLoyaltyFree = false;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('cart');

    notifyListeners();
  }

  // Переключить использование бесплатной пиццы
  void toggleLoyaltyFree() {
    _useLoyaltyFree = !_useLoyaltyFree;
    notifyListeners();
  }

  // Установить использование бесплатной пиццы
  void setLoyaltyFree(bool value) {
    _useLoyaltyFree = value;
    notifyListeners();
  }
}
