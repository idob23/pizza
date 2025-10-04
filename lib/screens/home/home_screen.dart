import 'package:flutter/material.dart';
import '../../config/constants.dart';
import '../../config/theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          // Кнопка корзины
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined),
                onPressed: () {
                  // TODO: Переход в корзину
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Корзина пока пуста')),
                  );
                },
              ),
              // TODO: Добавить счетчик товаров
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Баннер рабочего времени
            _buildWorkingHoursBanner(),

            // Программа лояльности
            _buildLoyaltyCard(context),

            // Заголовок меню
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Наше меню',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
            ),

            // Сетка пицц (пока заглушки)
            _buildPizzaGrid(),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkingHoursBanner() {
    final now = DateTime.now();
    final currentTime =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    // Простая проверка рабочего времени
    final isOpen = now.hour >= 10 && now.hour < 22;

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isOpen ? AppTheme.successColor : AppTheme.errorColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            isOpen ? Icons.check_circle : Icons.schedule,
            color: Colors.white,
            size: 24,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isOpen ? 'Мы работаем!' : 'Мы закрыты',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Время работы: ${AppConstants.workingHoursStart} - ${AppConstants.workingHoursEnd}',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoyaltyCard(BuildContext context) {
    // TODO: Получить из Provider реальное количество заказов
    const currentOrders = 3;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryColor,
            AppTheme.primaryColor.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.loyalty, color: Colors.white),
              SizedBox(width: 8),
              Text(
                'Программа лояльности',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Заказов до бесплатной пиццы: ${AppConstants.loyaltyFreePizzaCount - currentOrders}',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 12),
          // Прогресс-бар
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: currentOrders / AppConstants.loyaltyFreePizzaCount,
              backgroundColor: Colors.white30,
              valueColor:
                  const AlwaysStoppedAnimation<Color>(AppTheme.secondaryColor),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '$currentOrders / ${AppConstants.loyaltyFreePizzaCount}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPizzaGrid() {
    // Временные данные для отображения
    final pizzas = [
      {'name': 'Пепперони', 'price': '450₽', 'icon': Icons.local_pizza},
      {'name': 'Маргарита', 'price': '400₽', 'icon': Icons.local_pizza},
      {'name': 'Четыре сыра', 'price': '500₽', 'icon': Icons.local_pizza},
      {'name': 'Мясная', 'price': '550₽', 'icon': Icons.local_pizza},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.8,
        ),
        itemCount: pizzas.length,
        itemBuilder: (context, index) {
          final pizza = pizzas[index];
          return Card(
            child: InkWell(
              onTap: () {
                // TODO: Переход к деталям пиццы
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Выбрана: ${pizza['name']}')),
                );
              },
              borderRadius: BorderRadius.circular(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Изображение пиццы (пока иконка)
                  Container(
                    height: 140,
                    decoration: BoxDecoration(
                      color: AppTheme.backgroundColor,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        pizza['icon'] as IconData,
                        size: 80,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          pizza['name'] as String,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'от ${pizza['price']}',
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppTheme.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
