import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response;
import 'package:moonit/app/data/services/client.dart';
import 'package:moonit/app/utils/constant.dart';

class ProductApi {
  final Client _client = Get.find<Client>();

  Future<Response?> getProductsByFilter(Map<String, dynamic> variables) async {
    final result = await _client.dio.get("${Constant.REST_BASE_URL}/shops/products/all", queryParameters: variables);
    return result;
  }

  Future<Response?> getProductForDetailPage(String productId) async {
    final result = await _client.dio.get("${Constant.REST_BASE_URL}/products/$productId");
    return result;
  }

  Future<Response?> addToCart(Map<String, dynamic> variables) async {
    final result = await _client.dio.post("${Constant.REST_BASE_URL}/cart/add", data: variables);
    return result;
  }
}