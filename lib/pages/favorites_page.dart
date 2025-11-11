import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import '../models/product.dart';

class FavoritesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Favoris (${context.watch<FavoritesProvider>().count})'),
      ),
      body: Consumer<FavoritesProvider>(
        builder: (context, favorites, child) => favorites.items.isEmpty
            ? Center(child: Text('Aucun favori'))
            : ListView.builder(
          itemCount: favorites.items.length,
          itemBuilder: (context, index) {
            final product = favorites.items[index];
            return Card(
              child: ListTile(
                leading: CircleAvatar(child: Text(product.name[0])),
                title: Text(product.name),
                subtitle: Text('${product.price} MAD'),
              ),
            );
          },
        ),
      ),
    );
  }
}