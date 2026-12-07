import 'package:flutter/material.dart';
import '../core/app_routes.dart';

class SlideMenuViewModel extends ChangeNotifier {
  final String userName = 'Marvis Ighedosa';
  final String userEmail = 'dosamarvis@gmail.com';
  final String userAvatar = 'assets/avatar/avatar.png';

  void closeMenu(BuildContext context) {
    Navigator.pop(context);
  }

  void navigateToOption(BuildContext context, String optionName) {
    Navigator.pop(context);
    if (optionName == 'My profile' || optionName == 'Orders') {
      Navigator.pushNamed(context, AppRoutes.orders);
    } else if (optionName == 'Payment method') {
      Navigator.pushNamed(context, AppRoutes.payment);
    }
  }

  void logOut(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (route) => false);
  }
}