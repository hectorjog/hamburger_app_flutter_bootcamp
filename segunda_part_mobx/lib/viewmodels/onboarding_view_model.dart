import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import '../core/app_routes.dart';

part 'onboarding_view_model.g.dart';

class OnboardingViewModel = _OnboardingViewModelBase with _$OnboardingViewModel;

abstract class _OnboardingViewModelBase with Store {
  final PageController pageController = PageController();

  @observable
  int currentPage = 0;

  @action
  void onPageChanged(int index) {
    currentPage = index;
  }

  @action
  void onPrimaryButtonPressed(BuildContext context) {
    if (currentPage < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.register);
    }
  }

  void skip(BuildContext context) {
    Navigator.pushReplacementNamed(context, AppRoutes.register);
  }

  void goToLogin(BuildContext context) {
    Navigator.pushReplacementNamed(context, AppRoutes.login);
  }

  void dispose() {
    pageController.dispose();
  }
}
