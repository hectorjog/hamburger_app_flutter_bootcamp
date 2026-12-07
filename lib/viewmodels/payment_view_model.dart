import 'package:flutter/material.dart';
import '../core/app_routes.dart';
class PaymentViewModel extends ChangeNotifier {
  // 0 = Mastercard, 1 = PayPal, 2 = Stripe, 3 = Pay on arrival
  int _selectedMethod = 0;
  int get selectedMethod => _selectedMethod;

  final double deliveryFee = 20.0;
  final double subtotal = 520.0;
  double get total => deliveryFee + subtotal;

  void selectPaymentMethod(int index) {
    _selectedMethod = index;
    notifyListeners();
  }


  void proceedToPayment(BuildContext context) {
    if (_selectedMethod == 3) {
      Navigator.pushNamed(context, AppRoutes.orderSuccess);
    } else {
      Navigator.pushNamed(context, AppRoutes.paymentCard);
    }
  }
  /*void proceedToPayment(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Continuando con método de pago #$_selectedMethod...')),
    );
    if (_selectedMethod == 3) {
      Navigator.pushNamed(context, AppRoutes.orderSuccess);
    } else {
      Navigator.pushNamed(context, AppRoutes.paymentCard);
    }
  }*/
}