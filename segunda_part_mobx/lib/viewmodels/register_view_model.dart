import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import '../core/app_routes.dart';
import '../repositories/auth_repository.dart';

part 'register_view_model.g.dart';

class RegisterViewModel = _RegisterViewModelBase with _$RegisterViewModel;

abstract class _RegisterViewModelBase with Store {
  final AuthRepository _authRepository;

  _RegisterViewModelBase({AuthRepository? authRepository})
      : _authRepository = authRepository ?? AuthRepositoryImpl();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  @observable
  bool isLoading = false;

  @action
  Future<void> register(BuildContext context) async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    if (email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor completa todos los campos')),
      );
      return;
    }

    if (password != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Las contraseñas no coinciden')),
      );
      return;
    }

    isLoading = true;
    final success = await _authRepository.register(email, password);
    isLoading = false;

    if (success && context.mounted) {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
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

  void goToLogin(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.login);
  }

  void skip(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (route) => false);
  }

  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
  }
}
