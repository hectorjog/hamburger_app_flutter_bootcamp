import 'package:flutter/material.dart';
import '../../core/app_colores.dart';
import '../../viewmodels/order_success_view_model.dart';

class OrderSuccessView extends StatelessWidget {
  OrderSuccessView({Key? key}) : super(key: key);

  final OrderSuccessViewModel _viewModel = OrderSuccessViewModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new, size: 18),
                  onPressed: () => _viewModel.goBackToHome(context),
                  padding: EdgeInsets.zero,
                ),
              ),

              const Spacer(),

              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColores.dotGreen, width: 1.5),
                ),
                child: const Icon(
                  Icons.check,
                  color: AppColores.dotGreen,
                  size: 46,
                ),
              ),
              const SizedBox(height: 32),

              const Text(
                'Your order has been\nsuccessfully placed',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColores.textBlack,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 16),

              const Text(
                'Sit and relax while your orders is being worked on . It’ll take 5min before you get it',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                  height: 1.5,
                ),
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: SizedBox(
          height: 55,
          child: ElevatedButton(
            onPressed: () => _viewModel.goBackToHome(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColores.primaryOrange,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              elevation: 0,
            ),
            child: const Text(
              'Go back to home',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}