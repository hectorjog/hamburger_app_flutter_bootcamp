import '../models/cart_item_model.dart';
import '../models/food_item_model.dart';
import '../models/order_model.dart';

abstract class FoodRepository {
  Future<List<Map<String, String>>> getCategories();
  Future<List<FoodItemModel>> getPopularFoods();
  Future<List<CartItemModel>> getCartItems();
  Future<List<OrderModel>> getOrders();
  Future<bool> submitPayment({
    required int paymentMethodIndex,
    String? cardNumber,
    String? expDate,
    String? cvv,
  });
}

class FoodRepositoryImpl implements FoodRepository {
  final List<CartItemModel> _cartStorage = [
    CartItemModel(
      id: '1',
      title: 'The Macdonalds',
      subtitle: 'Classic cheesburger',
      price: 23.99,
      imagePath: 'assets/burger.png',
      quantity: 1,
    ),
    CartItemModel(
      id: '2',
      title: 'The Macdonalds',
      subtitle: 'Classic cheesburger',
      price: 23.99,
      imagePath: 'assets/burger.png',
      quantity: 1,
    ),
    CartItemModel(
      id: '3',
      title: 'The Macdonalds',
      subtitle: 'Classic cheesburger',
      price: 23.99,
      imagePath: 'assets/burger.png',
      quantity: 1,
    ),
  ];

  @override
  Future<List<Map<String, String>>> getCategories() async {
    return [
      {'name': 'Pizza', 'image': 'assets/pizza.png'},
      {'name': 'Burger', 'image': 'assets/burger.png'},
      {'name': 'Sausage', 'image': 'assets/sausage.png'},
      {'name': 'Sandwich', 'image': 'assets/sandwich.png'},
    ];
  }

  @override
  Future<List<FoodItemModel>> getPopularFoods() async {
    return [
      FoodItemModel(
        id: 'f1',
        title: 'Big cheese burger',
        subtitle: 'Classic cheesburger',
        address: 'No 10 opp lekki phase 1 bridge in sangotedo estate',
        rating: '4+',
        calories: '300cal',
        prepTime: '5-10min',
        description:
            'Our simple, classic cheeseburger begins with a 100% pure beef burger seasoned with just a pinch of salt and pepper. The McDonald's Cheeseburger is topped with a tangy pickle, chopped onions, ketchup, mustard, and a slice of melty American cheese.',
        price: 23.99,
        imagePath: 'assets/burger.png',
        isFavorite: true,
      ),
      FoodItemModel(
        id: 'f2',
        title: 'Medium cheese burger',
        subtitle: 'Classic cheesburger',
        address: 'No 10 opp lekki phase 1 bridge in sangotedo estate',
        rating: '4+',
        calories: '250cal',
        prepTime: '5-10min',
        description:
            'Delicious toasted bun with seasoned beef patty, melted cheese, fresh lettuce and signature sauce.',
        price: 19.99,
        imagePath: 'assets/burger.png',
        isFavorite: false,
      ),
    ];
  }

  @override
  Future<List<CartItemModel>> getCartItems() async {
    return List<CartItemModel>.from(_cartStorage);
  }

  @override
  Future<List<OrderModel>> getOrders() async {
    return [
      OrderModel(
        id: 'o1',
        title: 'The Macdonalds',
        subtitle: 'Classic cheesburger',
        price: 23.99,
        quantity: 1,
        isCompleted: true,
        imagePath: 'assets/burger.png',
      ),
      OrderModel(
        id: 'o2',
        title: 'The Macdonalds',
        subtitle: 'Classic cheesburger',
        price: 23.99,
        quantity: 1,
        isCompleted: true,
        imagePath: 'assets/burger.png',
      ),
      OrderModel(
        id: 'o3',
        title: 'The Macdonalds',
        subtitle: 'Classic cheesburger',
        price: 23.99,
        quantity: 1,
        isCompleted: true,
        imagePath: 'assets/burger.png',
      ),
      OrderModel(
        id: 'o4',
        title: 'Big boys Cheese burger',
        subtitle: 'Double beef',
        price: 18.50,
        quantity: 2,
        isCompleted: false,
        imagePath: 'assets/burger.png',
      ),
    ];
  }

  @override
  Future<bool> submitPayment({
    required int paymentMethodIndex,
    String? cardNumber,
    String? expDate,
    String? cvv,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }
}
