import 'package:flutter/material.dart';

class OrdersViewModel extends ChangeNotifier {
  // Estado: true = Complete orders, false = Pending orders
  bool _showCompleted = true;
  bool get showCompleted => _showCompleted;

  // Lista simulada de órdenes
  final List<Map<String, dynamic>> _allOrders = [
    {
      'title': 'The Macdonalds',
      'subtitle': 'Classic cheesburger',
      'price': 23.99,
      'quantity': 1,
      'isCompleted': true,
      'image': 'assets/product_details/burger.png',
    },
    {
      'title': 'The Macdonalds',
      'subtitle': 'Classic cheesburger',
      'price': 23.99,
      'quantity': 1,
      'isCompleted': true,
      'image': 'assets/product_details/burger.png',
    },
    {
      'title': 'The Macdonalds',
      'subtitle': 'Classic cheesburger',
      'price': 23.99,
      'quantity': 1,
      'isCompleted': true,
      'image': 'assets/product_details/burger.png',
    },
    {
      'title': 'Big boys Cheese burger',
      'subtitle': 'Double beef',
      'price': 18.50,
      'quantity': 2,
      'isCompleted': false,
      'image': 'assets/product_details/burger.png',
    },
  ];

  List<Map<String, dynamic>> get filteredOrders {
    return _allOrders.where((o) => o['isCompleted'] == _showCompleted).toList();
  }

  void switchTab(bool completed) {
    _showCompleted = completed;
    notifyListeners();
  }

  void orderAgain(BuildContext context, String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Agregando nuevamente "$title" al carrito...')),
    );
  }
}
