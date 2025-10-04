import 'package:flutter/foundation.dart';
import '../models/product.dart';

class ProductsProvider with ChangeNotifier {
  List<Product> _products = [];
  bool _isLoading = false;
  String? _error;

  List<Product> get products => _products;
  List<Product> get availableProducts =>
      _products.where((p) => p.isAvailable).toList();
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Загрузка списка пицц
  Future<void> fetchProducts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // TODO: Вызов API для получения списка продуктов
      // final response = await _apiClient.get('/products');
      // _products = (response as List)
      //     .map((json) => Product.fromJson(json))
      //     .toList();

      // Временные mock данные
      await Future.delayed(const Duration(seconds: 1));
      _products = [
        Product(
          id: '1',
          name: 'Пепперони',
          description: 'Томатный соус, моцарелла, пепперони',
          price25cm: 450,
          price30cm: 650,
          price35cm: 850,
          isAvailable: true,
          sortOrder: 1,
        ),
        Product(
          id: '2',
          name: 'Маргарита',
          description: 'Томатный соус, моцарелла, томаты, базилик',
          price25cm: 400,
          price30cm: 600,
          price35cm: 800,
          isAvailable: true,
          sortOrder: 2,
        ),
        Product(
          id: '3',
          name: 'Четыре сыра',
          description: 'Сливочный соус, моцарелла, чеддер, пармезан, дор-блю',
          price25cm: 500,
          price30cm: 700,
          price35cm: 900,
          isAvailable: true,
          sortOrder: 3,
        ),
        Product(
          id: '4',
          name: 'Мясная',
          description:
              'Томатный соус, моцарелла, ветчина, бекон, курица, говядина',
          price25cm: 550,
          price30cm: 750,
          price35cm: 950,
          isAvailable: true,
          sortOrder: 4,
        ),
      ];

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Ошибка загрузки меню: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
    }
  }

  // Получить продукт по ID
  Product? getProductById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  // Очистка ошибки
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
