import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:moonit/app/data/models/products/product_model.dart';
import 'package:moonit/app/data/models/shops/category_model.dart';
import 'package:moonit/app/data/models/shops/shops_by_category.dart';
import 'package:moonit/app/data/provider/local/category_hive_provider.dart';
import 'package:moonit/app/data/repositories/home_repository.dart';
import 'package:moonit/app/global_widget/tostification/toastification.dart';
import 'package:moonit/app/routes/app_pages.dart';
import 'package:moonit/app/utils/image_const/image_constant.dart';
import 'package:toastification/toastification.dart';

class HomeController extends GetxController {
  final HomeRepository repository;

  HomeController({required this.repository});

  final selectedIndex = 0.obs;
  final dropDownValue = "".obs;
  final dropDownItems = <String>[].obs;
  final carouselCurrentIndex = 0.obs;
  final carouselImage = [].obs;
  final categoryImages = [HomeImages.TOP_WEAR, HomeImages.BOTTOM_WEAR, HomeImages.DRESS, HomeImages.ETHNIC_WEAR, HomeImages.FOOT_WEAR];
  final topLevelCategoryList = <CategoryModel>[].obs;
  final shopByCategory = <String, ShopsByCategory>{}.obs;
  final selectedCategory = "".obs;
  final productList = <ProductModel>[].obs;
  final isShowingShop = true.obs;
  final isLoading = false.obs;
  final isShopFilterLoading = false.obs;
  final isProductFilterLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    dropDownItems.add("All Category");
    dropDownValue.value = dropDownItems.first;
    getCategories();
  }

  void onBottomTabChanges(int index) {
    selectedIndex.value = index;
    if(index == 2) {
      Get.toNamed(Routes.CART_PAGE);
    }
  }

  void onDropDownValueChange(String value) {
    dropDownValue.value = value;
  }

  void onCarouselImageChange(index) => carouselCurrentIndex.value = index;

  Future<void> getCategories() async {
    isLoading(true);
    try {
      final result = await repository.getCategory();
      if(result != null && result.statusCode == 200) {
        for (var category in CategoryModel.listFromJson(result.data["data"])) {
          if(category.id == "clothing_root") {
            for (var subCategory in category.subcategories) {
              topLevelCategoryList.add(subCategory);
              if(!dropDownItems.contains(subCategory.name)) dropDownItems.add(subCategory.name);
            }
          } else {
            topLevelCategoryList.add(category);
            if(!dropDownItems.contains(category.name)) dropDownItems.add(category.name);
          }
        }
        CategoryHiveProvider.storeAppDropDownItems({ "dropDownItems": dropDownItems });
        getShopByCategory("clothing_topwear");
      } else {
        Tostification.tostification(Get.context!,
            descriptionText:  result?.data["error"].toString() ?? "",
            toastificationType: ToastificationType.error
        );
      }
    } on DioException catch (error) {
      Tostification.tostification(Get.context!,
          descriptionText:  error.response?.data["error"].toString() ?? "",
          toastificationType: ToastificationType.error
      );
    } catch(error) {
      Tostification.tostification(Get.context!,
          descriptionText: error.toString(),
          toastificationType: ToastificationType.error
      );
    } finally {
      isLoading(false);
    }
  }

  void getShopByCategory(String categoryId) async {
    isShopFilterLoading(true);
    isShowingShop.value = true;
    try {
      selectedCategory.value = categoryId;
      final result = await repository.getShopByCategory(categoryId);
      if(result != null && result.statusCode == 200) {
        shopByCategory[categoryId] = ShopsByCategory.fromJson(result.data["data"]);
      } else {
        Tostification.tostification(Get.context!,
            descriptionText:  result?.data["error"].toString() ?? "",
            toastificationType: ToastificationType.error
        );
      }
    } on DioException catch (error) {
      Tostification.tostification(Get.context!,
          descriptionText:  error.response?.data["error"].toString() ?? "",
          toastificationType: ToastificationType.error
      );
    } catch (error) {
      Tostification.tostification(Get.context!,
          descriptionText: error.toString(),
          toastificationType: ToastificationType.error
      );
    } finally {
      isShopFilterLoading(false);
    }
  }

  Future<void> getProducts() async {
    isProductFilterLoading(true);
    isShowingShop.value = false;
    try {
      final result = await repository.getProducts();
      if(result != null && result.statusCode == 200) {
        productList.value = ProductModel.listFromJson(result.data["data"]["products"]);
      } else {
        Tostification.tostification(Get.context!,
            descriptionText:  result?.data["error"].toString() ?? "",
            toastificationType: ToastificationType.error
        );
      }
    } on DioException catch (error) {
      Tostification.tostification(Get.context!,
          descriptionText:  error.response?.data["error"].toString() ?? "",
          toastificationType: ToastificationType.error
      );
    } catch (error) {
      Tostification.tostification(Get.context!,
          descriptionText: error.toString(),
          toastificationType: ToastificationType.error
      );
    } finally {
      isProductFilterLoading(false);
    }
  }

  void onHeaderCategoryTap(String categoryId) async {
    await Get.toNamed(Routes.PRODUCT_CATEGORY_PAGE,
      arguments: dropDownItems,
      parameters: {
        "categoryId": categoryId,
        "dropDownValue": dropDownItems[0]
    });
  }

  void onExploreMoreTap() async {
    if(isShowingShop.value) {
      await Get.toNamed(Routes.ALL_SHOP_PAGE, arguments: topLevelCategoryList, parameters: {
        "selectedCategory": selectedCategory.value,
        "dropDownValue": dropDownItems[0]
      });
    } else {
      await Get.toNamed(Routes.PRODUCT_CATEGORY_PAGE,
        arguments: dropDownItems,
        parameters: {
          "categoryId": selectedCategory.value,
          "dropDownValue": dropDownItems[0]
        });
    }
  }
  
  void onSingleShopTap(String shopId) async {
    await Get.toNamed(Routes.SINGLE_SHOP_PAGE, arguments: dropDownItems, parameters: {
      "shopId": shopId,
      "dropDownValue": dropDownItems[0]
    });
  }

  void onProductClick(ProductModel product) async {
    await Get.toNamed(Routes.PRODUCT_DETAIL_PAGE, arguments: product);
  }
}
