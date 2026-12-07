import 'package:flutter/material.dart';
import '../core/app_routes.dart';
class HomeViewModel extends ChangeNotifier {
  // Estado:  la categoría seleccionada (inicia en 0, ej: "Burger")
  int _selectedCategoryIndex = 0;
  int get selectedCategoryIndex => _selectedCategoryIndex;

  // Lista de categorías que se mostrarán horizontalmente
  final List<Map<String, String>> categories = [
    {'name': 'Pizza', 'image': 'assets/product_details/pizza.png'},
    {'name': 'Burger', 'image': 'assets/product_details/burger.png'},
   {'name': 'Sausage', 'image': 'assets/product_details/sausage.png'},
    {'name': 'Sandwich', 'image': 'assets/product_details/sandwich.png'},
  ];

  void selectCategory(int index) {
    _selectedCategoryIndex = index;
    notifyListeners();
  }

  void openDrawer(BuildContext context) {
    Scaffold.of(context).openDrawer();
  }
  void openSlideMenu(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.slideMenu);
  }

  void openProductDetails(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.productDetails);
  }

  void openCart(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.cart);
  }
}