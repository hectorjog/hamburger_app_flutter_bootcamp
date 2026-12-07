import 'package:flutter/material.dart';
import '../views/onboarding/onboarding_view.dart';
import '../views/register/register_view.dart';
import '../views/login/login_view.dart';
import '../views/forgot_password/forgot_password_view.dart';
import '../views/home/home_view.dart';
import '../views/product_details/product_details_view.dart';
import '../views/cart/cart_view.dart';
import '../views/menu/slide_menu_view.dart';
import '../views/orders/orders_view.dart';
import '../views/payments/payment_view.dart';
import '../views/payments/payment_card_view.dart';
import '../views/orders/order_success_view.dart';

class AppRoutes {

  static const String onboarding = '/';
  static const String register = '/register';
  static const String login = '/login';
  static const String forgotPassword = '/forgot-password';
  static const String home = '/home';
  static const String productDetails = '/product-details';
  static const String cart = '/cart';
  static const String slideMenu = '/slide-menu';
  static const String orders = '/orders';
  static const String payment = '/payment';
  static const String paymentCard = '/payment-card';
  static const String orderSuccess = '/order-success';
  static Map<String, WidgetBuilder> get routes => {
    onboarding: (context) => const OnBoardingView(),
    register: (context) => const RegisterView(),
    login: (context) => const LoginView(),
    forgotPassword: (context) => const ForgotPasswordView(),
    home: (context) => const HomeView(),
    productDetails: (context) => const ProductDetailsView(),
    cart: (context) => const CartView(),
    slideMenu: (context) => const SlideMenuView(),
    orders: (context) => const OrdersView(),
    payment: (context) => const PaymentView(),
    paymentCard: (context) => const PaymentCardView(),
    orderSuccess: (context) => OrderSuccessView(),
  };
}