import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoping_cart_app/models/product_model.dart';
import 'package:shoping_cart_app/providers/cart_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text("Your cart")),
      body: cart.cartItems.isEmpty
          ? Center(child: Text("cart is Empty"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cart.cartItems[index];
                      return ListTile(
                        title: Text(item.name),
                        subtitle: Text('₹${item.price}x ${item.quantity}'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: () => item.quantity > 1
                                  ? cart.addCart(
                                      ProductModel(
                                        id: item.id,
                                        name: item.name,
                                        price: item.price,
                                        imageUrl: item.imageUrl,
                                        description: item.description,
                                        quantity: -1, // this trick will reduce
                                      ),
                                    )
                                  : cart.removeFromCart(item),
                              icon: Icon(Icons.remove),
                            ),
                            Text(
                              '₹${item.price * item.quantity}',
                              style: TextStyle(fontSize: 20),
                            ),
                            IconButton(
                              onPressed: () => cart.addCart(item),
                              icon: Icon(Icons.add),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
