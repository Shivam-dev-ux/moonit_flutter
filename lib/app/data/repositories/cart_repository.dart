import 'package:dio/dio.dart';
import 'package:moonit/app/data/provider/remote/cart_api.dart';

class CartRepository {
  final CartApi cartApi;

  CartRepository({required this.cartApi});

  Future<Response?> getCartDetail() async {
    final response = await cartApi.getCartDetail();
    return response;
  }
}