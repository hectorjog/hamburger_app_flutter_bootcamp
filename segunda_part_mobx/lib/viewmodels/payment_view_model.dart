import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import '../core/app_routes.dart';

part 'payment_view_model.g.dart';

class PaymentViewModel = _PaymentViewModelBase with _$PaymentViewModel;

abstract class _PaymentViewModelBase with Store {
  @observable
  int selectedMethod = 0;

  final double deliveryFee = 20.0;
  final double subtotal = 520.0;

  @computed
  double get total => deliveryFee + subtotal;

  @action
  void selectPaymentMethod(int index) {
    selectedMethod = index;
  }

  void proceedToPayment(BuildContext context) {
    if (selectedMethod == 3) {
      Navigator.pushNamed(context, AppRoutes.orderSuccess);
    } else {
      Navigator.pushNamed(context, AppRoutes.paymentCard);
    }
  }
}
