import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import '../core/app_routes.dart';
import '../repositories/auth_repository.dart';

part 'login_view_model.g.dart';

class LoginViewModel = _LoginViewModelBase with _$LoginViewModel;

abstract class _LoginViewModelBase with Store {
  final AuthRepository _authRepository;

  _LoginViewModelBase({AuthRepository? authRepository})
      : _authRepository = authRepository ?? AuthRepositoryImpl();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @observable
  bool isLoading = false;

  @action
  Future<void> login(BuildContext context) async {
    isLoading = true;
    final success = await _authRepository.login(
      emailController.text.trim(),
      passwordController.text.trim(),
    );
    isLoading = false;
    if (success && context.mounted) {
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (route) => false);
    }
  }

  @action
  Future<void> signInWithGoogle(BuildContext context) async {
    isLoading = true;
    final success = await _authRepository.loginWithGoogle();
    isLoading = false;
    if (success && context.mounted) {
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (route) => false);
    }
  }

  void goToForgotPassword(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.forgotPassword);
  }

  void goToRegister(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.register);
  }

  void skip(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (route) => false);
  }

  void dispose() {
    emailController.dispose();
    passwordController.dispose();
  }
}
