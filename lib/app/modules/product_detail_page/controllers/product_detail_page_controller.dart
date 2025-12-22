import 'package:carousel_slider/carousel_controller.dart';
import 'package:carousel_slider/carousel_options.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:moonit/app/data/models/cart/cart_model.dart';
import 'package:moonit/app/data/models/products/product_model.dart';
import 'package:moonit/app/data/provider/local/category_hive_provider.dart';
import 'package:moonit/app/data/repositories/cart_repository.dart';
import 'package:moonit/app/data/repositories/product_repository.dart';
import 'package:moonit/app/global_widget/tostification/toastification.dart';
import 'package:moonit/app/routes/app_pages.dart';
import 'package:toastification/toastification.dart';

class ProductDetailPageController extends GetxController {
  final ProductRepository repository;
  final CartRepository cartRepository;

  ProductDetailPageController({required this.repository, required this.cartRepository});

  final product = (Get.arguments as ProductModel).obs;
  final selectedProduct = Rxn<ProductModel>();
  final dropDownValue = "".obs;
  final dropDownItems = <String>[].obs;
  final isShopAndProductFilterLoading = false.obs;
  final sliderIndex = 0.obs;
  CarouselSliderController carouselController = CarouselSliderController();
  final productQuantity = 1.obs;
  final selectedIndex = 0.obs;
  final isInCart = <String, bool>{}.obs;
  final inDataLoading = false.obs;
  final isSubmitting = false.obs;

  @override
  void onInit() {
    super.onInit();
    getData();
  }

  getData() async {
    inDataLoading(true);
    await getDropDownItems();
    await getProductDetails();
    changeSelectedProduct(0);
    inDataLoading(false);
  }

  Future<void> getDropDownItems() async {
    final storedDropDownItems = await CategoryHiveProvider.fetchAppDropDownItems();

    storedDropDownItems["dropDownItems"].forEach((item) {
      dropDownItems.add(item.toString());
    });
    dropDownValue.value = dropDownItems.first;
  }

  Future<void> getProductDetails() async {
    try {
      if(product.value.hasVariants) {
        final result = await repository.getProductForDetailPage(product.value.productId);
        if(result != null && result.statusCode == 200) {
          product.value = product.value.updateFromJson(result.data["data"]);
        }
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

    }
  }

  getCartDetail() async {
    final result = await cartRepository.getCartDetail();
    if(result != null && result.statusCode == 200) {
      CartModel.fromJson(result.data["data"]);
    }
  }

  void changeSelectedProduct(index) {
    if(product.value.hasVariants) {
      selectedProduct.value = product.value.variants?[index] ?? null;
      selectedIndex.value = index;
    } else {
      selectedProduct.value = product.value;
    }
  }

  void onDropDownValueChange(String value) {
    dropDownValue.value = value;
  }

  void onSliderPageChange(index, CarouselPageChangedReason reason) {
    sliderIndex.value = index;
    if(reason == CarouselPageChangedReason.manual) carouselController.animateToPage(index);
  }

  void onShopTap(String shopId) async {
    await Get.toNamed(Routes.SINGLE_SHOP_PAGE, arguments: dropDownItems, parameters: {
      "shopId": shopId,
      "dropDownValue": dropDownItems[0]
    });
  }

  void onProductQuantityIncreases() {
    productQuantity.value += 1;
  }

  void onProductQuantityDecrease() {
    if(productQuantity.value == 1) return;
    productQuantity.value -= 1;
  }

  Map<String, dynamic> get addToCartVariables {
    return {
      "product_id": product.value.productId,
      "quantity": productQuantity.value,
      if(product.value.hasVariants) "variant_id": selectedProduct.value?.productId ?? "",
    };
  }

  void onAddToCart() async {
    isSubmitting(true);
    try {
      final result = await repository.addToCart(addToCartVariables);
      if(result != null && result.statusCode == 200) {
        Tostification.tostification(Get.context!,
          descriptionText: result.data["message"].toString(),
          toastificationType: ToastificationType.success
        );
        isInCart[selectedProduct.value?.productId ?? ""] = true;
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
      isSubmitting(false);
    }
  }
}
