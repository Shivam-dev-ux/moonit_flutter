import 'package:get/get.dart';
import 'package:moonit/app/data/provider/remote/auth_api.dart';
import 'package:moonit/app/data/repositories/auth_repository.dart';
import 'package:moonit/app/data/repositories/local/auth_token_repository.dart';

import '../controllers/login_controller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(
      () => LoginController(
        authTokeRepository: AuthTokenRepository(),
        authRepository: AuthRepository(authApi: AuthApi())),
    );
  }
}
