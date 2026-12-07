import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../core/app_colors.dart';
import '../viewmodels/onboarding_view_model.dart';
import 'widgets/onboarding_page_widget.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({Key? key}) : super(key: key);

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final OnboardingViewModel _viewModel = OnboardingViewModel();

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
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
              child: Row(
                children: [
                  Image.asset('assets/logo.png', height: 30),
                  const Spacer(),
                  TextButton(
                    onPressed: () => _viewModel.skip(context),
                    child: const Text(
                      'Skip',
                      style: TextStyle(color: AppColors.primaryOrange, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView(
                controller: _viewModel.pageController,
                onPageChanged: _viewModel.onPageChanged,
                children: const [
                  OnboardingPageWidget(
                    title: 'Order from your favourite\nstores or vendors',
                    imagePath: 'assets/phone_map.png',
                  ),
                  OnboardingPageWidget(
                    title: 'Choose from a wide range of\ndelicious meals',
                    imagePath: 'assets/meals.png',
                  ),
                  OnboardingPageWidget(
                    title: 'Enjoy instant delivery\nand payment',
                    imagePath: 'assets/delivery_man.png',
                    isDeliveryDriver: true,
                  ),
                ],
              ),
            ),
            Observer(
              builder: (_) {
                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(3, (index) {
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(horizontal: 4.0),
                          height: 8.0,
                          width: 8.0,
                          decoration: BoxDecoration(
                            color: _viewModel.currentPage == index
                                ? AppColors.dotGreen
                                : AppColors.dotGrey,
                            shape: BoxShape.circle,
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 30),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: () => _viewModel.onPrimaryButtonPressed(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryOrange,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15.0),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            'Create an account',
                            style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: () => _viewModel.goToLogin(context),
                      child: const Text(
                        'login',
                        style: TextStyle(
                          color: AppColors.primaryOrange,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
