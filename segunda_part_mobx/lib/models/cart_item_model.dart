class CartItemModel {
  final String id;
  final String title;
  final String subtitle;
  final double price;
  final String imagePath;
  int quantity;

  CartItemModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.imagePath,
    this.quantity = 1,
  });
}
