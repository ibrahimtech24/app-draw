import 'dart:convert';

import 'package:api_course/Model/product_model.dart';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = "https://api.escuelajs.co/api/v1";
  final String categoryUrl = "https://api.escuelajs.co/api/v1";

  Future<Product?> fetchProduct() async {
    try {
      var url = Uri.parse('$baseUrl/products');
      var response = await http.get(url);
      if (response.statusCode == 200) {
        var jsonString = response.body;
        return productFromMap(jsonString).first;
      } else {
        print('Failed to load product. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error: $e');

      print(e);
    }
    return null;
  }

  Future<Category?> fetchCategory() async {
    try {
      var url = Uri.parse('$categoryUrl/categories');
      var response = await http.get(url);
      if (response.statusCode == 200) {
        var jsonList = json.decode(response.body);
        return Category.fromMap(jsonList.first);
      } else {
        print('Failed to load category. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error: $e');

      print(e);
    }
    return null;
  }
}
