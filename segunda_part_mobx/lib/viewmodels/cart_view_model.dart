import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import '../core/app_routes.dart';
import '../models/cart_item_model.dart';
import '../repositories/food_repository.dart';

part 'cart_view_model.g.dart';

class CartViewModel = _CartViewModelBase with _$CartViewModel;

abstract class _CartViewModelBase with Store {
  final FoodRepository _foodRepository;

  _CartViewModelBase({FoodRepository? foodRepository})
      : _foodRepository = foodRepository ?? FoodRepositoryImpl() {
    loadCart();
  }

  @observable
  ObservableList<CartItemModel> items = ObservableList<CartItemModel>();

  @observable
  int? swipedItemIndex = 2;

  @computed
  double get totalAmount {
    double total = 0.0;
    for (var item in items) {
      total += item.price * item.quantity;
    }
    return total;
  }

  @action
  Future<void> loadCart() async {
    final loaded = await _foodRepository.getCartItems();
    items = ObservableList.of(loaded);
  }

  @action
  void incrementItem(int index) {
    items[index].quantity++;
    items = ObservableList.of(items);
  }

  @action
  void decrementItem(int index) {
    if (items[index].quantity > 1) {
      items[index].quantity--;
      items = ObservableList.of(items);
    }
  }

  @action
  void removeItem(int index) {
    items.removeAt(index);
    if (swipedItemIndex == index) {
      swipedItemIndex = null;
    }
  }

  @action
  void toggleSwipeActions(int index) {
    if (swipedItemIndex == index) {
      swipedItemIndex = null;
    } else {
      swipedItemIndex = index;
    }
  }

  void processToPayment(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.payment);
  }
}
