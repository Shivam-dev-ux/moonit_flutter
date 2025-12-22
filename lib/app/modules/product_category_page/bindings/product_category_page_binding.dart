import 'package:get/get.dart';
import 'package:moonit/app/data/provider/remote/product_api.dart';
import 'package:moonit/app/data/repositories/product_repository.dart';

import '../controllers/product_category_page_controller.dart';

class ProductCategoryPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductCategoryPageController>(
      () => ProductCategoryPageController(repository: ProductRepository(productApi: ProductApi())),
    );
  }
}
