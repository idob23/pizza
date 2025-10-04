class ApiConstants {
  // Пока используем localhost, потом заменим на реальный URL
  static const String baseUrl = 'http://localhost:3000/api';
  static const String wsUrl = 'ws://localhost:3000';
  static const String imageBaseUrl = 'http://localhost:3000/images/';
}

class AppConstants {
  static const double deliveryCost = 150;
  static const double minOrderAmount = 500;
  static const int loyaltyFreePizzaCount = 10;
  static const String workingHoursStart = '10:00';
  static const String workingHoursEnd = '22:00';

  // Информация о пиццерии
  static const String appName = 'Пицца Усть-Нера';
  static const String appDescription = 'Доставка вкусной пиццы';
}
