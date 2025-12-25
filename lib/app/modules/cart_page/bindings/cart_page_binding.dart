import 'package:get/get.dart';
import 'package:moonit/app/data/provider/remote/cart_api.dart';
import 'package:moonit/app/data/repositories/cart_repository.dart';

import '../controllers/cart_page_controller.dart';

class CartPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CartPageController>(
      () => CartPageController(
        repository: CartRepository(cartApi: CartApi())
      ),
    );
  }
}
