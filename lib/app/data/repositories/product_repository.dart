import 'package:dio/dio.dart';
import 'package:moonit/app/data/provider/remote/product_api.dart';

class ProductRepository {
  final ProductApi productApi;

  const ProductRepository({required this.productApi});

  Future<Response?> getProductsByFilter(Map<String, dynamic> variables) async {
    final response = await productApi.getProductsByFilter(variables);
    return response;
  }

  Future<Response?> getProductForDetailPage(String productId) async {
    final response = await productApi.getProductForDetailPage(productId);
    return response;
  }

  Future<Response?> addToCart(Map<String, dynamic> variables) async {
    final response = await productApi.addToCart(variables);
    return response;
  }
}