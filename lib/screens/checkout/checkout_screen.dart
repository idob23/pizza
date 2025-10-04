import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../config/theme.dart';
import '../../providers/cart_provider.dart';
import '../../providers/order_provider.dart';
import '../../providers/auth_provider.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _addressController = TextEditingController();
  final _commentController = TextEditingController();

  String _deliveryType = 'delivery'; // 'delivery' или 'pickup'
  String _paymentMethod = 'cash'; // 'cash' или 'card'

  @override
  void initState() {
    super.initState();
    // Загрузить имя пользователя если есть
    final user = Provider.of<AuthProvider>(context, listen: false).user;
    if (user?.name != null) {
      _nameController.text = user!.name!;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    if (cart.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.go('/home');
      });
      return const SizedBox.shrink();
    }

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Оформление заказа'),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Имя
                    const Text(
                      'Ваше имя',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        hintText: 'Введите ваше имя',
                        prefixIcon: Icon(Icons.person),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Введите ваше имя';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 24),

                    // Тип доставки
                    const Text(
                      'Способ получения',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildDeliveryTypeSelector(),

                    const SizedBox(height: 16),

                    // Адрес (если доставка)
                    if (_deliveryType == 'delivery') ...[
                      const Text(
                        'Адрес доставки',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _addressController,
                        decoration: const InputDecoration(
                          hintText: 'Улица, дом, квартира',
                          prefixIcon: Icon(Icons.location_on),
                        ),
                        maxLines: 2,
                        validator: (value) {
                          if (_deliveryType == 'delivery') {
                            if (value == null || value.trim().isEmpty) {
                              return 'Введите адрес доставки';
                            }
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 24),
                    ],

                    // Способ оплаты
                    const Text(
                      'Способ оплаты',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildPaymentMethodSelector(),

                    const SizedBox(height: 24),

                    // Комментарий
                    const Text(
                      'Комментарий к заказу (необязательно)',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _commentController,
                      decoration: const InputDecoration(
                        hintText: 'Например: позвоните за 10 минут',
                        prefixIcon: Icon(Icons.comment),
                      ),
                      maxLines: 3,
                    ),
                  ],
                ),
              ),
            ),

            // Итоговая сумма и кнопка
            _buildBottomSection(context, cart),
          ],
        ),
      ),
    );
  }

  Widget _buildDeliveryTypeSelector() {
    return Row(
      children: [
        Expanded(
          child: _buildRadioOption(
            title: 'Доставка',
            subtitle: '150₽',
            value: 'delivery',
            groupValue: _deliveryType,
            icon: Icons.delivery_dining,
            onChanged: (value) {
              setState(() {
                _deliveryType = value!;
              });
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildRadioOption(
            title: 'Самовывоз',
            subtitle: 'Бесплатно',
            value: 'pickup',
            groupValue: _deliveryType,
            icon: Icons.store,
            onChanged: (value) {
              setState(() {
                _deliveryType = value!;
              });
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentMethodSelector() {
    return Row(
      children: [
        Expanded(
          child: _buildRadioOption(
            title: 'Наличные',
            subtitle: 'При получении',
            value: 'cash',
            groupValue: _paymentMethod,
            icon: Icons.payments,
            onChanged: (value) {
              setState(() {
                _paymentMethod = value!;
              });
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildRadioOption(
            title: 'Картой',
            subtitle: 'Онлайн',
            value: 'card',
            groupValue: _paymentMethod,
            icon: Icons.credit_card,
            onChanged: (value) {
              setState(() {
                _paymentMethod = value!;
              });
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRadioOption({
    required String title,
    required String subtitle,
    required String value,
    required String groupValue,
    required IconData icon,
    required Function(String?) onChanged,
  }) {
    final isSelected = value == groupValue;

    return InkWell(
      onTap: () => onChanged(value),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? AppTheme.primaryColor : AppTheme.textHint,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
          color: isSelected ? AppTheme.primaryColor.withOpacity(0.1) : null,
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 32,
              color:
                  isSelected ? AppTheme.primaryColor : AppTheme.textSecondary,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color:
                    isSelected ? AppTheme.primaryColor : AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 12,
                color:
                    isSelected ? AppTheme.primaryColor : AppTheme.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomSection(BuildContext context, CartProvider cart) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Итого к оплате:',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${cart.total.toStringAsFixed(0)}₽',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: Consumer<OrderProvider>(
                  builder: (context, orderProvider, child) {
                    return ElevatedButton(
                      onPressed: orderProvider.isLoading
                          ? null
                          : () => _submitOrder(context),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: orderProvider.isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white),
                                ),
                              )
                            : const Text(
                                'Подтвердить заказ',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _submitOrder(BuildContext context) async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final cart = Provider.of<CartProvider>(context, listen: false);
    final orderProvider = Provider.of<OrderProvider>(context, listen: false);

    final order = await orderProvider.createOrder(
      items: cart.items,
      deliveryType: _deliveryType,
      deliveryAddress:
          _deliveryType == 'delivery' ? _addressController.text : null,
      paymentMethod: _paymentMethod,
      isLoyaltyFree: cart.useLoyaltyFree,
      comment: _commentController.text.trim().isEmpty
          ? null
          : _commentController.text,
    );

    if (order != null && context.mounted) {
      // Очищаем корзину
      await cart.clear();

      // Переходим на экран успешного заказа
      context.go('/order-success/${order.id}');
    } else if (context.mounted) {
      // Показываем ошибку
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(orderProvider.error ?? 'Ошибка создания заказа'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
    }
  }
}
