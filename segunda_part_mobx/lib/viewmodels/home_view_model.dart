import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import '../core/app_routes.dart';
import '../models/food_item_model.dart';
import '../repositories/food_repository.dart';

part 'home_view_model.g.dart';

class HomeViewModel = _HomeViewModelBase with _$HomeViewModel;

abstract class _HomeViewModelBase with Store {
  final FoodRepository _foodRepository;

  _HomeViewModelBase({FoodRepository? foodRepository})
      : _foodRepository = foodRepository ?? FoodRepositoryImpl() {
    loadData();
  }

  @observable
  int selectedCategoryIndex = 1;

  @observable
  ObservableList<Map<String, String>> categories = ObservableList<Map<String, String>>();

  @observable
  ObservableList<FoodItemModel> popularRestaurants = ObservableList<FoodItemModel>();

  @action
  Future<void> loadData() async {
    final cats = await _foodRepository.getCategories();
    final foods = await _foodRepository.getPopularFoods();
    categories = ObservableList.of(cats);
    popularRestaurants = ObservableList.of(foods);
  }

  @action
  void selectCategory(int index) {
    selectedCategoryIndex = index;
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
