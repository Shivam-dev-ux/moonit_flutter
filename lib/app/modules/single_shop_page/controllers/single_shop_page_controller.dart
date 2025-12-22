import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:moonit/app/data/models/pagination_state_model.dart';
import 'package:moonit/app/data/models/products/product_model.dart';
import 'package:moonit/app/data/repositories/single_shop_repository.dart';
import 'package:moonit/app/global_widget/mixins/infinite_scroll_mixin.dart';
import 'package:moonit/app/global_widget/tostification/toastification.dart';
import 'package:moonit/app/routes/app_pages.dart';
import 'package:toastification/toastification.dart';

class SingleShopPageController extends GetxController with InfiniteScrollMixin {
  final SingleShopRepository repository;

  SingleShopPageController({required this.repository});

  final RxList<String> dropDownItems = Get.arguments ?? [];
  final shopId = Get.parameters["shopId"];
  final dropDownValue = (Get.parameters["dropDownValue"] ?? "").obs;
  final productList = <ProductModel>[].obs;
  final pagination = Rxn<PaginationStateModel>();
  final isLoadingProductsDetails = false.obs;

  @override
  void onInit() {
    super.onInit();
    getShopProducts();
  }

  Future<void> getShopProducts() async {
    isLoadingProductsDetails(true);
    try {
      final result = await repository.getShopProducts({
        "shop_id": shopId,
        "page": 1,
        "limit": 10
      });
      if (result != null && result.statusCode == 200) {
        productList.value =
            ProductModel.listFromJson(result.data["data"]["products"]);
        pagination.value =
            PaginationStateModel.fromJson(result.data["data"]["pagination"]);
        hasNextPage = pagination.value?.hasNext ?? false;
        currentPage++;
      } else {
        Tostification.tostification(Get.context!,
            descriptionText: result?.data["error"].toString() ?? "",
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
      isLoadingProductsDetails(false);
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

  @override
  Future<void> fetchNextPage(int index) async {
    if (!hasNextPage) return;
    try {
      if (shouldFetchNextPage(index, hasNextPage)) {
        final result = await repository.getShopProducts({
          "shop_id": "",
          "page": 1,
          "limit": 10
        });
        if (result != null && result.statusCode == 200) {
          productList.value =
              ProductModel.listFromJson(result.data["data"]["products"]);
          pagination.value =
              PaginationStateModel.fromJson(result.data["data"]["pagination"]);
          hasNextPage = pagination.value?.hasNext ?? false;
          currentPage++;
        } else {
          Tostification.tostification(Get.context!,
              descriptionText: result?.data["error"].toString() ?? "",
              toastificationType: ToastificationType.error
          );
        }
      }
    } on DioException catch (error) {
      Tostification.tostification(Get.context!,
          descriptionText: error.response?.data["error"].toString() ?? "",
          toastificationType: ToastificationType.error
      );
    } catch (error) {
      Tostification.tostification(Get.context!,
          descriptionText: error.toString(),
          toastificationType: ToastificationType.error
      );
    }
  }

  @override
  bool shouldFetchNextPage(int index, bool hasNextPage) {
    return hasNextPage &&
        !isLoading &&
        index >= productList.length - 3;
  }
}
