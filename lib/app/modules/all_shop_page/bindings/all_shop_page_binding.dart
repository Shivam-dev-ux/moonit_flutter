import 'package:get/get.dart';
import 'package:moonit/app/data/provider/remote/home_api.dart';
import 'package:moonit/app/data/repositories/home_repository.dart';

import '../controllers/all_shop_page_controller.dart';

class AllShopPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AllShopPageController>(
      () => AllShopPageController(repository: HomeRepository(homeApi: HomeApi())),
    );
  }
}
