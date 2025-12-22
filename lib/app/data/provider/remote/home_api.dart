import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response;
import 'package:moonit/app/data/services/client.dart';
import 'package:moonit/app/utils/constant.dart';

class HomeApi {
  final _client =  Get.find<Client>();

  Future<Response?> getCategory() async {
    final result = await _client.dio.get("${Constant.CATALOG_API}/categories");
    return result;
  }

  Future<Response?> getShopByCategory(String categoryId) async {
    final result = await _client.dio.get("${Constant.CATALOG_API}/shops", queryParameters: { "subcategory_id": categoryId });
    return result;
  }

  Future<Response> getProducts() async {
    final result = await _client.dio.get("${Constant.REST_BASE_URL}/shops/products/all");
    return result;
  }
}