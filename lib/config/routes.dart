import 'package:go_router/go_router.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/home/home_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      // TODO: Добавить другие маршруты
      // GoRoute(
      //   path: '/auth/phone',
      //   builder: (context, state) => const PhoneScreen(),
      // ),
      // GoRoute(
      //   path: '/auth/verification',
      //   builder: (context, state) => const VerificationScreen(),
      // ),
      // GoRoute(
      //   path: '/product/:id',
      //   builder: (context, state) {
      //     final productId = state.pathParameters['id']!;
      //     return ProductDetailScreen(productId: productId);
      //   },
      // ),
      // GoRoute(
      //   path: '/cart',
      //   builder: (context, state) => const CartScreen(),
      // ),
      // GoRoute(
      //   path: '/checkout',
      //   builder: (context, state) => const CheckoutScreen(),
      // ),
      // GoRoute(
      //   path: '/profile',
      //   builder: (context, state) => const ProfileScreen(),
      // ),
    ],
  );
}
