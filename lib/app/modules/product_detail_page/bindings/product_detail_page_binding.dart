import 'package:get/get.dart';
import 'package:moonit/app/data/provider/remote/cart_api.dart';
import 'package:moonit/app/data/provider/remote/product_api.dart';
import 'package:moonit/app/data/repositories/cart_repository.dart';
import 'package:moonit/app/data/repositories/product_repository.dart';

import '../controllers/product_detail_page_controller.dart';

class ProductDetailPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductDetailPageController>(
      () => ProductDetailPageController(
        repository: ProductRepository(productApi: ProductApi()),
        cartRepository: CartRepository(cartApi: CartApi())
      ),
    );
  }
}
