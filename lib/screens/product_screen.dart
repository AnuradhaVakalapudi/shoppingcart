import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoping_cart_app/models/product_model.dart';
import 'package:shoping_cart_app/providers/cart_provider.dart';

class ProductScreen extends StatelessWidget {
  ProductScreen({super.key});
  final List<ProductModel> products = [
    ProductModel(
      id: 1,
      name: 'Shoes',
      imageUrl:
          "https://cdn.pixabay.com/photo/2017/08/20/10/28/leather-shoes-2661198_1280.jpg",
      description: 'Formal shoes',
      price: 40000,
    ),
    ProductModel(
      id: 2,
      name: 'Wrench',
      imageUrl:
          "https://cdn.pixabay.com/photo/2016/10/19/00/02/wrench-1751855_1280.jpg",
      description: 'For Repair',
      price: 1000,
    ),
    ProductModel(
      id: 3,
      name: 'Laptop',
      imageUrl:
          "https://cdn.pixabay.com/photo/2016/11/18/21/37/laptop-1836990_1280.jpg",
      description: 'work bench',
      price: 60000,
    ),
    ProductModel(
      id: 4,
      name: 'Earbuds',
      imageUrl:
          "https://www.bing.com/th/id/OIP.Ov4J_o_JfGI2bZSmWU9pOwHaLH?w=160&h=211&c=8&rs=1&qlt=70&o=7&cb=thws4&dpr=1.5&pid=3.1&rm=3",
      description: 'For Speaking',
      price: 4000,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Products'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, '/cart');
            },
            icon: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            margin: EdgeInsets.all(8),
            elevation: 4,
            child: ListTile(
              leading: Image.network(product.imageUrl),
              title: Text(product.name),
              subtitle: Text('₹${product.price}'),
              trailing: ElevatedButton(
                onPressed: () => cart.addCart(product),
                child: Text("Add to Cart"),
              ),
            ),
          );
        },
      ),
    );
  }
}
