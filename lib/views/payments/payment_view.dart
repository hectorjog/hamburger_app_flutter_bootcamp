import 'package:flutter/material.dart';
import '../../core/app_colores.dart';
import '../../viewmodels/payment_view_model.dart';

class PaymentView extends StatefulWidget {
  const PaymentView({Key? key}) : super(key: key);

  @override
  State<PaymentView> createState() => _PaymentViewState();
}

class _PaymentViewState extends State<PaymentView> {
  final PaymentViewModel _viewModel = PaymentViewModel();

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child:
          AnimatedBuilder(
            animation: _viewModel,
            builder: (context, _) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new, size: 18),
                    onPressed: () => Navigator.pop(context),
                    padding: EdgeInsets.zero,
                    alignment: Alignment.centerLeft,
                  ),
                  const SizedBox(height: 16),

                  const Text('Delivery method', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  _buildInfoRow('137 Teaticket Hwy, East\nFalmouth MA 2536', () {}),
                  const SizedBox(height: 12),
                  _buildInfoRow('+234 9011039271', () {}),
                  const SizedBox(height: 28),

                  const Text('Payment', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.grey.shade400),
                        ),
                        child: const Icon(Icons.add, color: Colors.black54),
                      ),
                      const SizedBox(width: 14),
                      _buildMethodCard(0, 'assets/payments/mastercard.png'),
                      const SizedBox(width: 14),
                      _buildMethodCard(1, 'assets/payments/paypal.png'),
                      const SizedBox(width: 14),
                      _buildMethodCard(2, 'assets/payments/stripe.png'),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // 3. Pay on arrival[cite: 11]
                  GestureDetector(
                    onTap: () => _viewModel.selectPaymentMethod(3),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: _viewModel.selectedMethod == 3 ? AppColores.primaryOrange : Colors.transparent,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            _viewModel.selectedMethod == 3 ? Icons.radio_button_checked : Icons.radio_button_off,
                            color: _viewModel.selectedMethod == 3 ? AppColores.primaryOrange : Colors.grey,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          const Text('Pay on arrival', style: TextStyle(fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Pay with cash/POS upon arrival',
                    style: TextStyle(color: AppColores.primaryOrange, fontSize: 11),
                  ),
                  const SizedBox(height: 40),

                  _buildPriceRow('Delivery Fee', '\$${_viewModel.deliveryFee.toStringAsFixed(0)}'),
                  const SizedBox(height: 10),
                  _buildPriceRow('Subtotal', '\$${_viewModel.subtotal.toStringAsFixed(0)}'),
                  const Divider(height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                      Text(
                        '\$${_viewModel.total.toStringAsFixed(0)}',
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: SizedBox(
          height: 55,
          child: ElevatedButton(
            onPressed: () =>
            { _viewModel.proceedToPayment(context),
            }, style: ElevatedButton.styleFrom(
              backgroundColor: AppColores.primaryOrange,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              elevation: 0,
            ),
            child: const Text('Proceed to Payment', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String text, VoidCallback onChange) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text, style: const TextStyle(fontSize: 14, color: Colors.black87, height: 1.4)),
        TextButton(
          onPressed: onChange,
          child: const Text('Change', style: TextStyle(color: AppColores.primaryOrange, fontSize: 13)),
        ),
      ],
    );
  }

  Widget _buildMethodCard(int index, String assetPath) {
    final isSelected = _viewModel.selectedMethod == index;
    return GestureDetector(
      onTap: () => _viewModel.selectPaymentMethod(index),
      child: Container(
        width: 56,
        height: 48,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColores.primaryOrange ,//isSelected ? AppColores.primaryOrange : Colors.grey.shade200,
            width: 1.5,
          ),
        ),
        child: Image.asset(assetPath, fit: BoxFit.contain),
      ),
    );
  }

  Widget _buildPriceRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.black54, fontSize: 14)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
      ],
    );
  }
}