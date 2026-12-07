import 'package:flutter/material.dart';
import '../core/app_routes.dart';

class ProductDetailsViewModel extends ChangeNotifier {
  int _quantity = 2;
  int get quantity => _quantity;

  bool _isDescriptionExpanded = false;
  bool get isDescriptionExpanded => _isDescriptionExpanded;

  final List<Map<String, dynamic>> toppings = [
  //{'name': 'Regular Bun', 'image': 'assets/bun.png', 'isSelected': true},
  //{'name': 'Cheese', 'image': 'assets/cheese.png', 'isSelected': false},
  {'name': 'Meat', 'image': 'assets/product_details/meat.png', 'isSelected': false},
  ];

  void incrementQuantity() {
    _quantity++;
    notifyListeners();
  }

  void decrementQuantity() {
    if (_quantity > 1) {
      _quantity--;
      notifyListeners();
    }
  }

  void toggleDescription() {
    _isDescriptionExpanded = !_isDescriptionExpanded;
    notifyListeners();
  }

  void toggleTopping(int index) {
    toppings[index]['isSelected'] = !toppings[index]['isSelected'];
    notifyListeners();
  }

  void addToCart(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Agregado: $_quantity Big boys Cheese burger'),
        backgroundColor: Colors.green,
        duration: const Duration(milliseconds: 800),
      ),
    );
    Navigator.pushNamed(context, AppRoutes.cart);
  }
}