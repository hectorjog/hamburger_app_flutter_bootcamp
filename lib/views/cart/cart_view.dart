import 'package:flutter/material.dart';
import '../../core/app_colores.dart';
import '../../model/cart_item_model.dart';
import '../../viewmodels/cart_view_model.dart';

class CartView extends StatefulWidget {
  const CartView({Key? key}) : super(key: key);

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  final CartViewModel _viewModel = CartViewModel();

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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.black87),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const Spacer(),
                  Column(
                    children: [
                      const Text(
                        'Delivery to',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      Row(
                        children: const [
                          Text(
                            'lekki phase 1, Estate',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: AppColores.primaryOrange,
                            ),
                          ),
                          Icon(Icons.keyboard_arrow_down, color: AppColores.primaryOrange, size: 18),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  const CircleAvatar(
                    radius: 20,
                    backgroundImage: AssetImage('assets/avatar/avatar.png'),
                  ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
              child: Text(
                'Your cart',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColores.textBlack,
                ),
              ),
            ),

       Expanded(
              child:
            AnimatedBuilder(
                animation: _viewModel,
                builder: (context, child) {
                  if (_viewModel.items.isEmpty) {
                    return const Center(
                      child: Text(
                        'Tu carrito está vacío',
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
                    itemCount: _viewModel.items.length,
                    itemBuilder: (context, index) {
                      final item = _viewModel.items[index];
                      final isSwiped = _viewModel.swipedItemIndex == index;

                      return _buildCartItemCard(item, index, isSwiped);
                    },
                  );
                },
              ),
            ),

             AnimatedBuilder(
              animation: _viewModel,
              builder: (context, child) {
                return Container(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                  decoration: const BoxDecoration(
                    color: Color(0xFFF9F9F9),
                  ),
                  child: Column(
                    children: [
                      // Fila del Total
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total',
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.black54,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            '\$${_viewModel.totalAmount.toStringAsFixed(0)}', // Muestra el total formateado
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppColores.textBlack,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Botón Naranja "Process to payment"
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: _viewModel.items.isEmpty
                              ? null
                              : () => _viewModel.processToPayment(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColores.primaryOrange,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            'Process to payment',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // Widget auxiliar para construir cada tarjeta del carrito y sus botones de acción lateral
  Widget _buildCartItemCard(CartItemModel item, int index, bool isSwiped) {
    return GestureDetector(
      // Permite deslizar horizontalmente o tocar para mostrar/ocultar los botones de editar/borrar
      onHorizontalDragEnd: (_) => _viewModel.toggleSwipeActions(index),
      onTap: () => _viewModel.toggleSwipeActions(index),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16.0),
        child: Row(
          children: [
            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // Imagen miniatura (si no está deslizada, se muestra completa)
                    if (!isSwiped) ...[
                      Image.asset(
                        item.imagePath,
                        height: 55,
                        width: 55,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(width: 12),
                    ],

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: AppColores.textBlack,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            item.subtitle,
                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '\$${item.price.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: AppColores.primaryOrange,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Row(
                      children: [
                      _buildCircleIconButton(
                          icon: Icons.remove,
                          onTap: () => _viewModel.decrementItem(index),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10.0),
                          child: Text(
                            '${item.quantity}',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    _buildCircleIconButton(
                          icon: Icons.add,
                          onTap: () => _viewModel.incrementItem(index),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            if (isSwiped) ...[
              const SizedBox(width: 12),
              // Botón Editar (Verde suave)
              GestureDetector(
                onTap: () {
                  // Navegar a Details para editar el producto
                },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.edit_outlined, color: Colors.green, size: 20),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
              onTap: () => _viewModel.removeItem(index),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // Botón circular naranja pequeño para el contador (- y +)
  Widget _buildCircleIconButton({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: const BoxDecoration(
          color: AppColores.primaryOrange,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 14),
      ),
    );
  }
}