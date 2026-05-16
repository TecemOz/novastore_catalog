import 'dart:convert';
import 'dart:io';

import '../data/dummy_products.dart';
import '../models/product.dart';

class ProductApiResponse {
  const ProductApiResponse({required this.products, this.errorMessage});

  final List<Product> products;
  final String? errorMessage;

  bool get hasError => errorMessage != null;
}

class ProductApiService {
  static const String apiUrl = 'https://wantapi.com/products.php';

  Future<ProductApiResponse> fetchProducts() async {
    try {
      final uri = Uri.parse(apiUrl);
      final client = HttpClient();
      final request = await client
          .getUrl(uri)
          .timeout(const Duration(seconds: 8));
      final response = await request.close().timeout(
        const Duration(seconds: 8),
      );

      if (response.statusCode != HttpStatus.ok) {
        client.close();
        return _fallbackResponse();
      }

      final responseBody = await response.transform(utf8.decoder).join();
      client.close();

      final jsonData = jsonDecode(responseBody);
      final products = _parseProducts(jsonData);

      if (products.isEmpty) {
        return _fallbackResponse();
      }

      return ProductApiResponse(products: products);
    } catch (_) {
      return _fallbackResponse();
    }
  }

  List<Product> _parseProducts(dynamic jsonData) {
    dynamic productList = jsonData;

    if (jsonData is Map<String, dynamic>) {
      productList =
          jsonData['data'] ?? jsonData['products'] ?? jsonData['items'];
    }

    if (productList is! List) {
      return [];
    }

    return productList
        .whereType<Map<String, dynamic>>()
        .map(Product.fromJson)
        .toList();
  }

  ProductApiResponse _fallbackResponse() {
    return const ProductApiResponse(
      products: dummyProducts,
      errorMessage:
          'Urunler API uzerinden alinamadi. Local dummy data gosteriliyor.',
    );
  }
}
