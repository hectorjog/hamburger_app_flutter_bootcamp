import 'package:flutter/material.dart';
import '../../viewmodels/onboarding_view_model.dart';
import '../../core/app_colores.dart';
import '../widgets/onboarding_page_widget.dart';

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({Key? key}) : super(key: key);
  @override
  State createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State {
  final OnboardingViewModel _viewModel = OnboardingViewModel();
  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                child: Row(
                  children: [
                    Image.asset('assets/onboarding/logo.png', height: 30),
                    const Spacer(),
                    TextButton(
                      onPressed:() {
                        _viewModel.skip(context);

                      },
                      child: const Text(
                        'Skip',
                        style: TextStyle(color: AppColores.primaryOrange, fontWeight: FontWeight.bold),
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
                      imagePath: 'assets/onboarding/onboarding_1.png',
                    ),
                    OnboardingPageWidget(
                      title: 'Choose from a wide range of\nhdelicious meals',
                      imagePath: 'assets/onboarding/onboarding_2.png',
                    ),
                    OnboardingPageWidget(
                      title: 'Enjoy instant delivery and payment',
                      imagePath: 'assets/onboarding/onboarding_3.png',

                      isDeliveryDriver: true,
                    ),
                  ],
                ),
              ),


              AnimatedBuilder(
                  animation: _viewModel,
                  builder: (context, child) {
                    return Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(3, (index) {
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin: const EdgeInsets.symmetric(horizontal: 4.0),
                              height: 8.0,
                              width: _viewModel.currentPage == index ? 8.0 : 8.0,
                              decoration: BoxDecoration(
                                color: _viewModel.currentPage == index
                                    ? AppColores.dotGreen
                                    : AppColores.dotGrey,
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
                              onPressed:(){
                                _viewModel.onPrimaryButtonPressed(context);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColores.primaryOrange,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20.0),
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
                          onPressed: () {
                            _viewModel.goToLogin(context);
                          },
                          child: const Text(
                            'login',
                            style: TextStyle(
                              color: AppColores.primaryOrange,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    );
                  }
              ),
            ],
          ),
        ),
      );

    /*Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset("assets/onboarding/logo.png"),
                  // Botón "Skip" alineado a la derecha
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text(
                        "Skip",
                        style: TextStyle(
                          color: Color(0xFFFF6B35),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
Column(
  mainAxisAlignment: .center,
  children: [
    Text("Order from your favourite stores",style: TextStyle(
      color: Colors.black87,
      fontWeight: FontWeight.bold,
      fontSize: 22,
    ),),
    Image.asset("assets/onboarding/onboarding_1.png")
  ],
),
            ]
          )
        )
    );*/
  }
}


