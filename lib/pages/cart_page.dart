import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Panier (${context.watch<CartProvider>().count})'),
      ),
      body: Consumer<CartProvider>(
        builder: (context, cart, child) => cart.items.isEmpty
            ? Center(child: Text('Le panier est vide'))
            : ListView.builder(
          itemCount: cart.items.length,
          itemBuilder: (context, index) {
            final product = cart.items[index];
            return Card(
              child: ListTile(
                leading: CircleAvatar(child: Text(product.name[0])),
                title: Text(product.name),
                subtitle: Text('${product.price} MAD'),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () => cart.remove(product),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}