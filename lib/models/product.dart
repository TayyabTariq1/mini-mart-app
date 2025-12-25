class Product {
  final String name;
  final String category;
  final double price;
  final String imageUrl;
  int quantity;

  Product({
    required this.name,
    required this.category,
    required this.price,
    required this.imageUrl,
    this.quantity = 1,
  });
}
