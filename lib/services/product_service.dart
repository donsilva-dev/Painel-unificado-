import 'package:painel/mocks/mock_products.dart';
import 'package:painel/models/product_model.dart';

class ProductService {
  Future<List<Product>> fetchProducts() async {
    await Future.delayed(const Duration(seconds: 1));
    return mockProducts;
  }
}
