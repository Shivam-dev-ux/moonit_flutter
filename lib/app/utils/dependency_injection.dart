import 'package:get/get.dart';
import 'package:moonit/app/data/provider/local/auth_token_provider.dart';
import 'package:moonit/app/data/repositories/local/auth_token_repository.dart';
import 'package:moonit/app/data/services/client.dart';

class DependencyInjection {
  static void init() {
    Get.put<AuthTokenRepository>(AuthTokenRepository());
    Get.put<Client>(Client().init());

    Get.put<AuthTokenProvider>(AuthTokenProvider());
  }
}
