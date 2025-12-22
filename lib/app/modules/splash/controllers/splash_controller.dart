import 'dart:io';

import 'package:get/get.dart';
import 'package:moonit/app/data/models/user/user_model.dart';
import 'package:moonit/app/data/repositories/local/auth_token_repository.dart';
import 'package:moonit/app/routes/app_pages.dart';
import 'package:moonit/app/utils/connection_status_singleton.dart';

class SplashController extends GetxController {
  final AuthTokenRepository repository;

  SplashController({required this.repository});

  final isLoggedIn = false.obs;
  final isLoading = true.obs;
  final currentUser = Rxn<User>();
  final connectionStatus = ConnectionStatusSingleton.instance;

  final loadFailed = true.obs;

  @override
  onInit() {
    super.onInit();
    ever(isLoggedIn, _fireRoute);
    connectionStatus.initialize();
    connectionStatus.myStream.listen((event) {
      splashLoad();
    });
  }

  void splashLoad() async {
    if (loadFailed.value && connectionStatus.hasConnection) {
      try {
        await repository.retriveTokenFromStore();
        if (repository.isUserLoggedIn()) {

        }
        isLoggedIn.value = repository.isUserLoggedIn();
        isLoading.value = false;
        loadFailed.value = false;
      } on SocketException catch (_) {
        loadFailed.value = true;
      }
    } else if (!connectionStatus.hasConnection) {

    }
  }

  _fireRoute(isLoggedin) async {
    await Future.delayed(Duration(seconds: 1));
    if (isLoggedin) {
      Get.offAllNamed(Routes.HOME);
    } else {
      if (connectionStatus.hasConnection) {
        Get.offAllNamed(Routes.LOGIN);
      } else {
        connectionStatus.showOfflinePopup();
      }
    }
  }
}
