import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import '../models/order_model.dart';
import '../repositories/food_repository.dart';

part 'orders_view_model.g.dart';

class OrdersViewModel = _OrdersViewModelBase with _$OrdersViewModel;

abstract class _OrdersViewModelBase with Store {
  final FoodRepository _foodRepository;

  _OrdersViewModelBase({FoodRepository? foodRepository})
      : _foodRepository = foodRepository ?? FoodRepositoryImpl() {
    loadOrders();
  }

  @observable
  bool showCompleted = true;

  @observable
  ObservableList<OrderModel> allOrders = ObservableList<OrderModel>();

  @computed
  List<OrderModel> get filteredOrders {
    return allOrders.where((o) => o.isCompleted == showCompleted).toList();
  }

  @action
  Future<void> loadOrders() async {
    final orders = await _foodRepository.getOrders();
    allOrders = ObservableList.of(orders);
  }

  @action
  void switchTab(bool completed) {
    showCompleted = completed;
  }

  void orderAgain(BuildContext context, String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Agregando nuevamente "\$title" al carrito...')),
    );
  }
}
