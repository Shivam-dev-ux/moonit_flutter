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

  Future<Response?> getCartItems() async {
    final result = await _client.dio.get("${Constant.REST_BASE_URL}/cart");
    return result;
  }
  
  Future<Response?> removeItemFromCart(String cartId) async {
    final result = await _client.dio.delete("${Constant.REST_BASE_URL}/cart/$cartId");
    return result;
  }

  Future<Response?> updateCartItemQuantity(String cartItemId, int quantity) async {
    final result = await _client.dio.put(
      "${Constant.REST_BASE_URL}/cart/item/$cartItemId",
      data: {
        "quantity": quantity
      }
    );
    return result;
  }
}