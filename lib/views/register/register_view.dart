import 'package:flutter/material.dart';
import '../../core/app_colores.dart';
import '../../viewmodels/register_view_model.dart';
import '../widgets/custom_text_field.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({Key? key}) : super(key: key);

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final RegisterViewModel _viewModel = RegisterViewModel();

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset('assets/onboarding/logo.png', height: 28), // Tu logo
                  const Spacer(),
                  TextButton(
                    onPressed: _viewModel.skip,
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        color: AppColores.primaryOrange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),


              const Text(
                'Create an account',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColores.textBlack,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Welcome friend, enter your details so lets get started in ordering food.',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 24),

              // 3. Campos del Formulario
              CustomTextField(
                label: 'Email Address',
                hintText: 'Enter email',
                controller: _viewModel.emailController,
              ),
              const SizedBox(height: 16),

              CustomTextField(
                label: 'Password',
                hintText: 'Enter password',
                controller: _viewModel.passwordController,
                isPassword: true,
              ),
              const SizedBox(height: 16),

              CustomTextField(
                label: 'Confirm Password',
                hintText: 'Confirm Password',
                controller: _viewModel.confirmPasswordController,
                isPassword: true,
              ),
              const SizedBox(height: 32),

              // 4. Botón Sign-in with Google
              Container(
                width: double.infinity,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: InkWell(
                  onTap: _viewModel.signInWithGoogle,
                  borderRadius: BorderRadius.circular(25),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.network( 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRjeX6ku69_92RMDzmUn_e0swxsNonUDN2JaTZ_XamgOw&s=10', height: 20.0, width: 20.0, ),                      const SizedBox(width: 10),
                      const Text(
                        'Sign-in with Google',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // 5. Botón Primario "Create an account"
              AnimatedBuilder(
                animation: _viewModel,
                builder: (context, child) {
                  return SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: _viewModel.isLoading ? null : () => _viewModel.register(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColores.primaryOrange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                        elevation: 0,
                      ),
                      child: _viewModel.isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                        'Create an account',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),

              // 6. Botón Secundario "Login to my account"
              Center(
                child: TextButton(
                  onPressed: () {
                    // Navegar a pantalla de Login
                  },
                  child: const Text(
                    'Login to my account',
                    style: TextStyle(
                      color: AppColores.primaryOrange,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}