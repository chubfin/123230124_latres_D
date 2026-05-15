import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

class ProductService {
  static const _productsUrl = 'https://dummyjson.com/products?limit=100';

  Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse(_productsUrl));

    if (response.statusCode != 200) {
      throw Exception('Gagal mengambil data produk.');
    }

    final decoded = jsonDecode(response.body);
    final products = decoded['products'];
    if (products is! List) {
      throw Exception('Format data produk tidak sesuai.');
    }

    return products
        .whereType<Map<String, dynamic>>()
        .map(Product.fromJson)
        .toList();
  }
}
