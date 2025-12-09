import 'package:flutter/material.dart';
import 'Home.dart';
import 'categories_page.dart';
import 'items_page.dart';
import 'details_page.dart';
import 'cart_page.dart';
import 'checkout_page.dart';
import 'orders_page.dart';

void main() {
  runApp(const PizzaApp());
}

class PizzaApp extends StatelessWidget {
  const PizzaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pizza App',
      theme: ThemeData(
        primaryColor: const Color(0xFFFF6F00),
        scaffoldBackgroundColor: const Color(0xFFFFF3E0),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFD32F2F),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF6F00),
          primary: const Color(0xFFFF6F00),
          secondary: const Color(0xFFFFC107),
        ),
        fontFamily: 'Cairo',
      ),


      home: const Home(),

      /*
routes: {
  '/categories': (context) => const CategoriesPage(),
  '/items': (context) => const ItemsPage(),
  '/details': (context) => const DetailsPage(),
  '/cart': (context) => const CartPage(),
  '/checkout': (context) => const CheckoutPage(),
  '/orders': (context) => const OrdersPage(),
},
*/

    );
  }
}
