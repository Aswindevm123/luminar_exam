

import 'package:flutter/material.dart';
import '../services/ApiService.dart';
import '../models/product.dart';
// import 'ProductDetailScreen.dart';
import 'ProductsDetailScreen.dart';

class ProductListScreen extends StatelessWidget {
   ApiService apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(title: Text('All Products Page ')),
      body: FutureBuilder<List<Product>>(
        future: apiService.fetchAllProducts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            final products = snapshot.data!;
            if (products.isEmpty) {
              return const Center(child: Text('No products available.'));
            }
            return ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return ListTile(
                  leading:  Icon(Icons.shopping_cart),
                  title: Text(product.name),
                  subtitle: Text('ID: ${product.id}'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.push(
                      context,
                MaterialPageRoute(builder:
                (context) {

                  return ProductDetailScreen(productId: product.id);
                },)
                    );
                  },
                );
              },
            );
          }
        },
      ),
    );
  }
}

