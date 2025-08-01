import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoping_cart_app/providers/cart_provider.dart';
import 'package:shoping_cart_app/screens/cart_screen.dart';
import 'package:shoping_cart_app/screens/product_screen.dart';
import 'package:shoping_cart_app/services/shared_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedService.init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CartProvider()..loadCartFromprefs(),
      child: MaterialApp(
        title: 'Shopping Cart',
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {'/': (_) => ProductScreen(), '/cart': (_) => CartScreen()},
      ),
    );
  }
}
