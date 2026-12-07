import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import '../core/app_routes.dart';

part 'order_success_view_model.g.dart';

class OrderSuccessViewModel = _OrderSuccessViewModelBase with _$OrderSuccessViewModel;

abstract class _OrderSuccessViewModelBase with Store {
  void goBackToHome(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (route) => false);
  }
}
