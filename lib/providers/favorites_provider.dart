import 'package:flutter/foundation.dart';
import '../models/product.dart';

class FavoritesProvider with ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => List.unmodifiable(_items);

  void toggle(Product product) {
    if (_items.contains(product)) {
      _items.remove(product);
    } else {
      _items.add(product);
    }
    product.isFavorite = !product.isFavorite;
    notifyListeners();
  }

  bool isFavorite(Product product) => _items.contains(product);

  int get count => _items.length;
}