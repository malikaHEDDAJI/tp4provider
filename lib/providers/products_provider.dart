import 'package:flutter/foundation.dart';
import '../models/product.dart';

class ProductsProvider with ChangeNotifier {
  List<Product> _products = [
    Product(name: 'iPhone 15', price: 12000, description: 'Téléphone dernier cri'),
    Product(name: 'Samsung Galaxy S24', price: 11000, description: 'Téléphone Android haut de gamme'),
    Product(name: 'MacBook Air', price: 15000, description: 'Ordinateur portable Apple'),
  ];

  List<Product> get products => _products;

  void addProduct(Product product) {
    _products.add(product);
    notifyListeners();
  }

  void sortByPrice() {
    _products.sort((a, b) => a.price.compareTo(b.price));
    notifyListeners();
  }
}