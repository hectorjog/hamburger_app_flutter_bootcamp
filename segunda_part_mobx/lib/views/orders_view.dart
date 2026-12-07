import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../core/app_colors.dart';
import '../models/order_model.dart';
import '../viewmodels/orders_view_model.dart';

class OrdersView extends StatefulWidget {
  const OrdersView({Key? key}) : super(key: key);

  @override
  State<OrdersView> createState() => _OrdersViewState();
}

class _OrdersViewState extends State<OrdersView> {
  final OrdersViewModel _viewModel = OrdersViewModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Padding(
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
                'Your orders',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textBlack),
              ),
              const SizedBox(height: 20),
              Observer(
                builder: (_) {
                  return Row(
                    children: [
                      _buildTabItem('Complete orders', _viewModel.showCompleted, () => _viewModel.switchTab(true)),
                      const SizedBox(width: 28),
                      _buildTabItem('Pending orders', !_viewModel.showCompleted, () => _viewModel.switchTab(false)),
                    ],
                  );
                },
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Observer(
                  builder: (_) {
                    final orders = _viewModel.filteredOrders;
                    return ListView.builder(
                      itemCount: orders.length,
                      itemBuilder: (context, index) {
                        return _buildOrderCard(orders[index]);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabItem(String label, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              color: isActive ? AppColors.textBlack : Colors.grey,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            height: 2,
            width: 50,
            color: isActive ? Colors.black87 : Colors.transparent,
          ),
        ],
      ),
    );
  }

  Widget _buildOrderCard(OrderModel order) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Image.asset(order.imagePath, height: 55, width: 55),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(order.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        Text(order.subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                        const SizedBox(height: 6),
                        Text(
                          '\\$${order.price.toStringAsFixed(2)}',
                          style: const TextStyle(color: AppColors.primaryOrange, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          const CircleAvatar(
                            radius: 9,
                            backgroundColor: AppColors.primaryOrange,
                            child: Icon(Icons.remove, size: 12, color: Colors.white),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Text('${order.quantity}', style: const TextStyle(fontWeight: FontWeight.bold)),
                          ),
                          const CircleAvatar(
                            radius: 9,
                            backgroundColor: AppColors.primaryOrange,
                            child: Icon(Icons.add, size: 12, color: Colors.white),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: () => _viewModel.orderAgain(context, order.title),
                        child: const Text(
                          'Order again',
                          style: TextStyle(
                            color: AppColors.primaryOrange,
                            fontSize: 11,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Positioned(
              top: 10,
              right: -26,
              child: Transform.rotate(
                angle: 0.785,
                child: Container(
                  width: 95,
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  color: order.isCompleted ? const Color(0xFF4CAF50) : AppColors.primaryOrange,
                  alignment: Alignment.center,
                  child: Text(
                    order.isCompleted ? 'Complete' : 'Pending',
                    style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
