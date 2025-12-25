import 'package:dio/dio.dart';
import 'package:moonit/app/data/provider/remote/cart_api.dart';

class CartRepository {
  final CartApi cartApi;

  CartRepository({required this.cartApi});

  Future<Response?> getCartDetail() async {
    final response = await cartApi.getCartDetail();
    return response;
  }

  Future<Response?> getCartItems() async {
    final response = await cartApi.getCartItems();
    return response;
  }

  Future<Response?> removeItemFromCart(String cartId) async {
    final response = await cartApi.removeItemFromCart(cartId);
    return response;
  }

  Future<Response?> updateCartItemQuantity(String cartItemId, int quantity) async {
    final response = await cartApi.updateCartItemQuantity(cartItemId, quantity);
    return response;
  }
}