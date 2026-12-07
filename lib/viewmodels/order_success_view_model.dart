import 'package:flutter/material.dart';
import '../core/app_routes.dart';
class OrderSuccessViewModel extends ChangeNotifier {
  void goBackToHome(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (route) => false);
  }
}