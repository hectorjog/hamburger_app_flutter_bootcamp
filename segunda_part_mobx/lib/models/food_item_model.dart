class FoodItemModel {
  final String id;
  final String title;
  final String subtitle;
  final String address;
  final String rating;
  final String calories;
  final String prepTime;
  final String description;
  final double price;
  final String imagePath;
  final bool isFavorite;

  FoodItemModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.address,
    required this.rating,
    required this.calories,
    required this.prepTime,
    required this.description,
    required this.price,
    required this.imagePath,
    this.isFavorite = false,
  });
}
