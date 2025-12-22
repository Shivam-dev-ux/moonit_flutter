import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:moonit/app/data/models/pagination_state_model.dart';
import 'package:moonit/app/data/models/shops/category_model.dart';
import 'package:moonit/app/data/models/shops/shops_by_category.dart';
import 'package:moonit/app/data/repositories/home_repository.dart';
import 'package:moonit/app/global_widget/tostification/toastification.dart';
import 'package:moonit/app/routes/app_pages.dart';
import 'package:toastification/toastification.dart';

class AllShopPageController extends GetxController { // with InfiniteScrollMixin {
  final HomeRepository repository;

  AllShopPageController({required this.repository});

  final RxList<CategoryModel> topLevelCategoryList = Get.arguments ?? [];
  final selectedCategory = (Get.parameters["selectedCategory"] ?? "clothing_topwear").obs;
  final dropDownValue = (Get.parameters["dropDownValue"] ?? "").obs;
  final dropDownItems = <String>[].obs;
  final isShopAndProductFilterLoading = false.obs;
  final shopByCategory = <String, ShopsByCategory>{}.obs;
  final pagination = Rxn<PaginationStateModel>();

  @override
  void onInit() {
    super.onInit();
    dropDownItems.add("All Category");
    List.generate(topLevelCategoryList.length, (index) => dropDownItems.add(topLevelCategoryList[index].name));
    getShopByCategory(selectedCategory.value);
  }

  void getShopByCategory(String categoryId) async {
    isShopAndProductFilterLoading(true);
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
      isShopAndProductFilterLoading(false);
    }
  }

  void onDropDownValueChange(String value) {
    dropDownValue.value = value;
  }

  void onSingleShopTap(String shopId) async {
    await Get.toNamed(Routes.SINGLE_SHOP_PAGE, arguments: dropDownItems, parameters: {
      "shopId": shopId,
      "dropDownValue": dropDownItems[0]
    });
  }

  // @override
  // Future<void> fetchNextPage(int index) async {
  //   if (!hasNextPage) return;
  //   try {
  //     if (shouldFetchNextPage(index, hasNextPage)) {
  //       isLoading = true;
  //
  //       final result = await repository.getShopByCategory(selectedCategory.value);
  //       if(result != null && result.statusCode == 200) {
  //         shopByCategory[selectedCategory.value] = ShopsByCategory.fromJson(result.data["data"]);
  //
  //         pagination.value?.updateFromJson(data['pagination']);
  //
  //         productList.addAll(newItems);
  //         hasNextPage = pagination.value?.hasNext ?? false;
  //         currentPage++;
  //
  //         isLoading = false;
  //       } else {
  //         Tostification.tostification(Get.context!,
  //             descriptionText:  result?.data["error"].toString() ?? "",
  //             toastificationType: ToastificationType.error
  //         );
  //       }
  //     } else {
  //       Tostification.tostification(Get.context!,
  //           descriptionText: result?.data["error"].toString() ?? "",
  //           toastificationType: ToastificationType.error
  //       );
  //     }
  //   } on DioException catch (error) {
  //     Tostification.tostification(Get.context!,
  //         descriptionText: error.response?.data["error"].toString() ?? "",
  //         toastificationType: ToastificationType.error
  //     );
  //   } catch (error) {
  //     Tostification.tostification(Get.context!,
  //         descriptionText: error.toString(),
  //         toastificationType: ToastificationType.error
  //     );
  //   }
  // }
  //
  // @override
  // bool shouldFetchNextPage(int index, bool hasNextPage) {
  //   return hasNextPage &&
  //       !isLoading &&
  //       index >= shopByCategory.length - 3;
  // }
}
