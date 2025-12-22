import 'package:get/get.dart';
import 'package:moonit/app/data/provider/remote/single_shop_api.dart';
import 'package:moonit/app/data/repositories/single_shop_repository.dart';

import '../controllers/single_shop_page_controller.dart';

class SingleShopPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SingleShopPageController>(
      () => SingleShopPageController(repository: SingleShopRepository(singleShopApi: SingleShopApi())),
    );
  }
}
