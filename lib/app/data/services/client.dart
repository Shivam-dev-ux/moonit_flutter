import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:moonit/app/data/provider/local/auth_token_provider.dart';

class Client extends GetxService {
  late Dio dio;

  Client init() {
    dio = Dio();

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _getAccessToken();

          if (token.isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }

          options.headers["Content-Type"] = "application/json";

          return handler.next(options);
        },
      ),
    );

    return this;
  }

  Future<String> _getAccessToken() async {
    await AuthTokenProvider.retrive;
    return AuthTokenProvider.toJson()["access_token"] ?? "";
  }
}