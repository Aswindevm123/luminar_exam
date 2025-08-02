
import 'package:flutter/material.dart';
import 'package:luminar_exam/views/AllProductsScreen.dart';
// import 'screens/ProductListScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product App FROM apI CALL',

      home: ProductListScreen(),
    );
  }
}
