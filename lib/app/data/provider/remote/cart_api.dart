import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response;
import 'package:moonit/app/data/services/client.dart';
import 'package:moonit/app/utils/constant.dart';

class CartApi {
  final _client =  Get.find<Client>();

  Future<Response?> getCartDetail() async {
    final result = await _client.dio.get("${Constant.CATALOG_API}/cart");
    return result;
  }
}