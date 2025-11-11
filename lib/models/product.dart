class Product {
  final String name;
  final double price;
  final String description;
  bool isFavorite;
  int stock;

  Product({
    required this.name,
    required this.price,
    required this.description,
    this.isFavorite = false,
    this.stock = 10,
  });
}