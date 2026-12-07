import 'package:flutter/material.dart';
import '../core/app_routes.dart';

class OnboardingViewModel extends ChangeNotifier {
  int _currentPage = 0;
  int get currentPage => _currentPage;

  final PageController pageController = PageController();

  void onPageChanged(int index) {
    _currentPage = index;
    notifyListeners();
  }

  void onPrimaryButtonPressed(BuildContext context) {
    if (_currentPage < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.register);
    }
  }
  void skip(BuildContext context) {
    Navigator.pushReplacementNamed(context, AppRoutes.home);
  }

  void completeOnboarding(BuildContext context) {
    Navigator.pushReplacementNamed(context, AppRoutes.register);
  }
  void goToLogin(BuildContext context) {
    Navigator.pushReplacementNamed(context, AppRoutes.login);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}