import 'package:flutter/material.dart';
import '../services/ApiService.dart';
// import '../services/api_service.dart';
import '../models/product.dart';

class ProductDetailScreen extends StatelessWidget {
  final String productId;

  ProductDetailScreen({required this.productId});

   ApiService apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Product Details of Api Call ')),
      body: FutureBuilder<Product>(
        future: apiService.fetchProductById(productId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("The Function has Shown Error - ${snapshot.error}"));
          } else {
            var product = snapshot.data!;
            return Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name,
                      style:
                      TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  Text('Product ID: ${product.id}',
                      style: TextStyle(fontSize: 20)),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}