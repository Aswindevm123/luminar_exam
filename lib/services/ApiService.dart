
//https://api.restful-api.dev/objects to list all



import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  final String baseUrl = 'https://api.restful-api.dev';

  Future<List<Product>> fetchAllProducts() async {
    final response = await http.get(Uri.parse('$baseUrl/objects'));
    if (response.statusCode >= 200 && response.statusCode <= 300) {
      List mydata = jsonDecode(response.body);
      return mydata.map((item) {
        return Product.fromJson(item);
      }).toList();
    } else {
      throw Exception('Failed to load products on Page``Screen');
    }
  }

  Future<Product> fetchProductById(String id) async {
    final response = await http.get(Uri.parse('$baseUrl/objects/$id'));
    if (response.statusCode >= 200 && response.statusCode <= 300) {
      return Product.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load product on Pa Screen');
    }
  }
}
