import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import '../repositories/auth_repository.dart';

part 'forgot_password_view_model.g.dart';

class ForgotPasswordViewModel = _ForgotPasswordViewModelBase with _$ForgotPasswordViewModel;

abstract class _ForgotPasswordViewModelBase with Store {
  final AuthRepository _authRepository;

  _ForgotPasswordViewModelBase({AuthRepository? authRepository})
      : _authRepository = authRepository ?? AuthRepositoryImpl();

  final TextEditingController emailController = TextEditingController();

  @observable
  bool isLoading = false;

  @action
  Future<void> sendResetLink(BuildContext context) async {
    isLoading = true;
    await _authRepository.sendPasswordReset(emailController.text.trim());
    isLoading = false;
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enlace enviado. Revisa tu correo.')),
      );
      Navigator.pop(context);
    }
  }

  void cancel(BuildContext context) {
    Navigator.pop(context);
  }

  void dispose() {
    emailController.dispose();
  }
}
