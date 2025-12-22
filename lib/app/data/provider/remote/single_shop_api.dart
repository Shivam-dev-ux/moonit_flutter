import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response;
import 'package:moonit/app/data/services/client.dart';
import 'package:moonit/app/utils/constant.dart';

class SingleShopApi {
  final _client =  Get.find<Client>();

  Future<Response?> getProductsByFilter(Map<String, dynamic> variables) async {
    final result = await _client.dio.get("${Constant.REST_BASE_URL}/shops/{shop_id}/products", queryParameters: variables);
    return result;
  }
}