import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  String? _token;
  bool _isLoading = false;
  String? _error;

  User? get user => _user;
  String? get token => _token;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _token != null && _user != null;

  // Инициализация - загрузка токена из SharedPreferences
  Future<void> init() async {
    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      _token = prefs.getString('auth_token');

      // TODO: Если есть токен, загрузить данные пользователя с API

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Отправка SMS кода
  Future<bool> sendSmsCode(String phone) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // TODO: Вызов API для отправки SMS
      // await _apiClient.post('/auth/send-code', {'phone': phone});

      await Future.delayed(const Duration(seconds: 1)); // Имитация запроса

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Ошибка отправки SMS: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Проверка SMS кода и авторизация
  Future<bool> verifyCode(String phone, String code) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // TODO: Вызов API для проверки кода
      // final response = await _apiClient.post('/auth/verify-code', {
      //   'phone': phone,
      //   'code': code,
      // });
      // _token = response['token'];
      // _user = User.fromJson(response['user']);

      // Временная имитация
      await Future.delayed(const Duration(seconds: 1));
      _token = 'temp_token_12345';
      _user = User(
        id: '1',
        phone: phone,
        name: null,
        createdAt: DateTime.now(),
      );

      // Сохранение токена
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', _token!);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Неверный код: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Обновление профиля пользователя
  Future<void> updateProfile({String? name}) async {
    if (_user == null) return;

    _isLoading = true;
    notifyListeners();

    try {
      // TODO: Вызов API для обновления профиля

      _user = _user!.copyWith(name: name);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Выход из аккаунта
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');

    _user = null;
    _token = null;
    _error = null;
    notifyListeners();
  }

  // Очистка ошибки
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
