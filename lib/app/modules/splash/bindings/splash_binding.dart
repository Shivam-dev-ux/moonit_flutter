import 'package:get/get.dart';
import 'package:moonit/app/data/repositories/local/auth_token_repository.dart';

import '../controllers/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashController>(
      () => SplashController(repository: AuthTokenRepository()),
    );
  }
}
