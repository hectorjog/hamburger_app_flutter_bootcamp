import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import '../core/app_routes.dart';

part 'product_details_view_model.g.dart';

class ProductDetailsViewModel = _ProductDetailsViewModelBase with _$ProductDetailsViewModel;

abstract class _ProductDetailsViewModelBase with Store {
  @observable
  int quantity = 2;

  @observable
  bool isDescriptionExpanded = false;

  @observable
  ObservableList<Map<String, dynamic>> toppings = ObservableList<Map<String, dynamic>>.of([
    {'name': 'Regular Bun', 'image': 'assets/bun.png', 'isSelected': true},
    {'name': 'Cheese', 'image': 'assets/cheese.png', 'isSelected': false},
    {'name': 'Meat', 'image': 'assets/meat.png', 'isSelected': false},
  ]);

  @action
  void incrementQuantity() {
    quantity++;
  }

  @action
  void decrementQuantity() {
    if (quantity > 1) {
      quantity--;
    }
  }

  @action
  void toggleDescription() {
    isDescriptionExpanded = !isDescriptionExpanded;
  }

  @action
  void toggleTopping(int index) {
    toppings[index]['isSelected'] = !(toppings[index]['isSelected'] as bool);
    toppings = ObservableList.of(toppings);
  }

  void addToCart(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.cart);
  }
}
