import 'package:flutter/material.dart';
import '../../core/app_colores.dart';
import '../../viewmodels/payment_card_view_model.dart';
import '../widgets/custom_text_field.dart';

class PaymentCardView extends StatefulWidget {
  const PaymentCardView({Key? key}) : super(key: key);

  @override
  State<PaymentCardView> createState() => _PaymentCardViewState();
}

class _PaymentCardViewState extends State<PaymentCardView> {
  final PaymentCardViewModel _viewModel = PaymentCardViewModel();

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
              IconButton(
                icon: const Icon(Icons.arrow_back_ios_new, size: 18),
                onPressed: () => Navigator.pop(context),
                padding: EdgeInsets.zero,
                alignment: Alignment.centerLeft,
              ),
              const SizedBox(height: 16),

              const Text(
                'Payment',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColores.textBlack),
              ),
              const SizedBox(height: 28),

              CustomTextField(
                label: 'Card details',
                hintText: 'Enter card details',
                controller: _viewModel.cardNumberController,
              ),
              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      label: 'Exp date',
                      hintText: 'DD/MM',
                      controller: _viewModel.expDateController,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CustomTextField(
                      label: 'CVV',
                      hintText: 'Enter CVV',
                      controller: _viewModel.cvvController,
                      isPassword: true,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: AnimatedBuilder(
          animation: _viewModel,
          builder: (context, _) {
            return SizedBox(
              height: 55,
              child: ElevatedButton(
                onPressed: _viewModel.isProcessing ? null : () => _viewModel.payNow(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColores.primaryOrange,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  elevation: 0,
                ),
                child: _viewModel.isProcessing
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Pay now', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            );
          },
        ),
      ),
    );
  }
}
