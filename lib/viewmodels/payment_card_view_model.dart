import 'package:flutter/material.dart';
import '../core/app_routes.dart';
class PaymentCardViewModel extends ChangeNotifier {
  final TextEditingController cardNumberController = TextEditingController();
  final TextEditingController expDateController = TextEditingController();
  final TextEditingController cvvController = TextEditingController();

  bool _isProcessing = false;
  bool get isProcessing => _isProcessing;

  void payNow(BuildContext context) {
    if (cardNumberController.text.isEmpty ||
        expDateController.text.isEmpty ||
        cvvController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor completa los datos de tu tarjeta')),
      );
      return;
    }

    _isProcessing = true;
    notifyListeners();

    Future.delayed(const Duration(seconds: 2), () {
      _isProcessing = false;
      notifyListeners();
      Navigator.pushNamed(context, AppRoutes.orderSuccess);
    });
  }

  @override
  void dispose() {
    cardNumberController.dispose();
    expDateController.dispose();
    cvvController.dispose();
    super.dispose();
  }
}