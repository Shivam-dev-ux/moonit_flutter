import 'package:dio/dio.dart';
import 'package:moonit/app/data/provider/remote/home_api.dart';

class HomeRepository {
  final HomeApi homeApi;

  HomeRepository({required this.homeApi});

  Future<Response?> getCategory() async {
    final response = await homeApi.getCategory();
    return response;
  }

  Future<Response?> getShopByCategory(String categoryId) async {
    final response = await homeApi.getShopByCategory(categoryId);
    return response;
  }

  Future<Response?> getProducts() async {
    final response = await homeApi.getProducts();
    return response;
  }
}