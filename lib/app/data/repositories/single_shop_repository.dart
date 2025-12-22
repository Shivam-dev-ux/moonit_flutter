import 'package:dio/dio.dart';
import 'package:moonit/app/data/provider/remote/single_shop_api.dart';

class SingleShopRepository {
  final SingleShopApi singleShopApi;

  const SingleShopRepository({required this.singleShopApi});

  Future<Response?> getShopProducts(Map<String, dynamic> variables) async {
    final response = await singleShopApi.getProductsByFilter(variables);
    return response;
  }
}