import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:moonit/app/data/models/pagination_state_model.dart';
import 'package:moonit/app/data/models/products/product_model.dart';
import 'package:moonit/app/data/repositories/product_repository.dart';
import 'package:moonit/app/global_widget/mixins/infinite_scroll_mixin.dart';
import 'package:moonit/app/global_widget/tostification/toastification.dart';
import 'package:moonit/app/routes/app_pages.dart';
import 'package:toastification/toastification.dart';

class ProductCategoryPageController extends GetxController with InfiniteScrollMixin {
  final ProductRepository repository;

  ProductCategoryPageController({
    required this.repository
  });

  final RxList<String> dropDownItems = Get.arguments ?? [];
  final categoryId = (Get.parameters["categoryId"] ?? "").obs;
  final dropDownValue = (Get.parameters["dropDownValue"] ?? "").obs;
  final productList = <ProductModel>[].obs;
  final isLoadingProductsDetails = false.obs;
  final successMessage = "".obs;
  final pagination = Rxn<PaginationStateModel>();

  @override
  void onInit() {
    super.onInit();
    getProducts();
  }

  filterParams() {
    return {
      "min_price": categoryId.value,
      "max_price": 5000,
      "category_id": "",
      "page": "",
      "per_page": 20
    };
  }

  Future<void> getProducts() async {
    isLoadingProductsDetails(true);
    try {
      final result = await repository.getProductsByFilter({
        "category_id": categoryId,
        "page": currentPage,
        "per_page": perPage
      });
      if(result != null && result.statusCode == 200) {
        productList.value = ProductModel.listFromJson(result.data["data"]["products"]);
        pagination.value = PaginationStateModel.fromJson(result.data["data"]["pagination"]);
        hasNextPage = pagination.value?.hasNext ?? false;
        currentPage++;
      } else {
        Tostification.tostification(Get.context!,
            descriptionText:  result?.data["error"].toString() ?? "",
            toastificationType: ToastificationType.error
        );
      }
    }  on DioException catch (error) {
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

  void onProductClick(ProductModel product) async {
    await Get.toNamed(Routes.PRODUCT_DETAIL_PAGE, arguments: product);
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
        isLoading = true;

        final result = await repository.getProductsByFilter({
          "category_id": categoryId,
          "page": currentPage,
          "per_page": perPage
        });

        if(result != null && result.statusCode == 200) {
          final data = result.data["data"];
          final List<ProductModel> newItems = (data['products'] as List)
              .map((e) => ProductModel.fromJson(e)).toList();

          pagination.value?.updateFromJson(data['pagination']);

          productList.addAll(newItems);
          hasNextPage = pagination.value?.hasNext ?? false;
          currentPage++;

          isLoading = false;
        } else {
          Tostification.tostification(Get.context!,
              descriptionText:  result?.data["error"].toString() ?? "",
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