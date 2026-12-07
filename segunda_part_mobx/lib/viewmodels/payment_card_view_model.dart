import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import '../core/app_routes.dart';
import '../repositories/food_repository.dart';

part 'payment_card_view_model.g.dart';

class PaymentCardViewModel = _PaymentCardViewModelBase with _$PaymentCardViewModel;

abstract class _PaymentCardViewModelBase with Store {
  final FoodRepository _foodRepository;

  _PaymentCardViewModelBase({FoodRepository? foodRepository})
      : _foodRepository = foodRepository ?? FoodRepositoryImpl();

  final TextEditingController cardNumberController = TextEditingController();
  final TextEditingController expDateController = TextEditingController();
  final TextEditingController cvvController = TextEditingController();

  @observable
  bool isProcessing = false;

  @action
  Future<void> payNow(BuildContext context) async {
    if (cardNumberController.text.isEmpty ||
        expDateController.text.isEmpty ||
        cvvController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor completa los datos de tu tarjeta')),
      );
      return;
    }

    isProcessing = true;
    final ok = await _foodRepository.submitPayment(
      paymentMethodIndex: 0,
      cardNumber: cardNumberController.text.trim(),
      expDate: expDateController.text.trim(),
      cvv: cvvController.text.trim(),
    );
    isProcessing = false;

    if (ok && context.mounted) {
      Navigator.pushNamed(context, AppRoutes.orderSuccess);
    }
  }

  void dispose() {
    cardNumberController.dispose();
    expDateController.dispose();
    cvvController.dispose();
  }
}
