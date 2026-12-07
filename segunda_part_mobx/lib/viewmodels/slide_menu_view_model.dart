import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import '../core/app_routes.dart';
import '../repositories/auth_repository.dart';

part 'slide_menu_view_model.g.dart';

class SlideMenuViewModel = _SlideMenuViewModelBase with _$SlideMenuViewModel;

abstract class _SlideMenuViewModelBase with Store {
  final AuthRepository _authRepository;

  _SlideMenuViewModelBase({AuthRepository? authRepository})
      : _authRepository = authRepository ?? AuthRepositoryImpl();

  final String userName = 'Marvis Ighedosa';
  final String userEmail = 'dosamarvis@gmail.com';
  final String userAvatar = 'assets/avatar.png';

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

  Future<void> logOut(BuildContext context) async {
    await _authRepository.logout();
    if (context.mounted) {
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (route) => false);
    }
  }
}
