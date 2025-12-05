import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductService {
  final String baseUrl = "https://dummyjson.com";

  Future<List<Product>> getProducts({int limit = 20, int skip = 0}) async {
    final url = Uri.parse("$baseUrl/products?limit=$limit&skip=$skip");

    try {
      final res = await http.get(url);

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        return (data["products"] as List)
            .map((json) => Product.fromJson(json))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      print("Error fetching products: $e");
      return [];
    }
  }

  Future<List<Product>> searchProducts(String query) async {
    if (query.isEmpty) return getProducts(limit: 100);

    final url = Uri.parse("$baseUrl/products/search?q=$query");

    try {
      final res = await http.get(url);

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        return (data["products"] as List)
            .map((json) => Product.fromJson(json))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      print("Error searching products: $e");
      return [];
    }
  }
}
