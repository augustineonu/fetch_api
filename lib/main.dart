import 'package:fetch_api/pages/product_page.dart';
import 'package:fetch_api/providers/product_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// a simple product list page
// with http and provider package
// structure our app with the folder pattern
// models, providers, pages
// calling public api (fakestoreapi.com)
// lets access the product provider

void main() {
  // this is where dependency injection happens
  // this makes the ProductProvider available throughout the app
  runApp(
    ChangeNotifierProvider(
      create: (context) => ProductProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fetch API Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const ProductPage(),
    );
  }
}


