import 'package:get/get.dart';
import 'package:moonit/app/data/provider/remote/home_api.dart';
import 'package:moonit/app/data/repositories/home_repository.dart';

import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(
      () => HomeController(repository: HomeRepository(homeApi: HomeApi())),
    );
  }
}
