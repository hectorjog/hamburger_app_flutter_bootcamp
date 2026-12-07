import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import '../model/cart_item_model.dart';

class CartViewModel extends ChangeNotifier {
  // Lista simulada de productos en el carrito (como en el diseño)
  final List<CartItemModel> _items = [
    CartItemModel(
      id: '1',
      title: 'The Macdonalds',
      subtitle: 'Classic cheesburger',
      price: 23.99,
      imagePath: 'assets/product_details/burger.png',
      quantity: 1,
    ),
    CartItemModel(
      id: '2',
      title: 'The Macdonalds',
      subtitle: 'Classic cheesburger',
      price: 23.99,
      imagePath: 'assets/product_details/burger.png',
      quantity: 1,
    ),
    CartItemModel(
      id: '3',
      title: 'The Macdonalds',
      subtitle: 'Classic cheesburger',
      price: 23.99,
      imagePath: 'assets/product_details/burger.png',
      quantity: 1,
    ),
  ];

  List<CartItemModel> get items => _items;

  int? _swipedItemIndex = 2;
  int? get swipedItemIndex => _swipedItemIndex;

  double get totalAmount {
    double total = 0.0;
    for (var item in _items) {
      total += item.price * item.quantity;
    }
    return total;
  }

  void incrementItem(int index) {
    _items[index].quantity++;
    notifyListeners();
  }

  // Decrementar cantidad (si llega a 0, lo elimina o lo deja en 1)
  void decrementItem(int index) {
    if (_items[index].quantity > 1) {
      _items[index].quantity--;
      notifyListeners();
    }
  }

  void removeItem(int index) {
    _items.removeAt(index);
    if (_swipedItemIndex == index) {
      _swipedItemIndex = null;
    }
    notifyListeners();
  }

  void toggleSwipeActions(int index) {
    if (_swipedItemIndex == index) {
      _swipedItemIndex = null;
    } else {
      _swipedItemIndex = index;
    }
    notifyListeners();
  }

  void processToPayment(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Procesando pago por \$${totalAmount.toStringAsFixed(2)}...'),
        backgroundColor: Colors.green,
      ),
    );
    if (_items.isEmpty) return;
    Navigator.pushNamed(context, AppRoutes.payment);
  }

}