class OrderModel {
  final String id;
  final String title;
  final String subtitle;
  final double price;
  final int quantity;
  final bool isCompleted;
  final String imagePath;

  OrderModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.quantity,
    required this.isCompleted,
    required this.imagePath,
  });
}
