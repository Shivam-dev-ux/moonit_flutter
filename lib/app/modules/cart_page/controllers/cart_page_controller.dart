import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:moonit/app/data/models/cart/carts.dart';
import 'package:moonit/app/data/repositories/cart_repository.dart';
import 'package:moonit/app/global_widget/tostification/toastification.dart';
import 'package:toastification/toastification.dart';

class CartPageController extends GetxController {
  final CartRepository repository;
  CartPageController({required this.repository});

  final cartItems = <Carts>[].obs;
  final isGettingCartData = false.obs;

  @override
  void onInit() {
    super.onInit();
    getCartItems();
  }

  void getCartItems() async {
    try{
      isGettingCartData(true);
      final result = await repository.getCartItems();
      final data = result?.data;
      if(data != null && data.isNotEmpty) {
        cartItems.value = Carts.listFromJson(data["data"]["carts"]);
      }
    } on DioException catch(error) {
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
      isGettingCartData(false);
    }
  }

  void removeItemFromCart(String cartId) async {
    try{
      final result = await repository.removeItemFromCart(cartId);
      if(result != null && result.statusCode == 200) {
        cartItems.removeWhere((e) => e.cartId == cartId);
        cartItems.refresh();
        Tostification.tostification(Get.context!,
          descriptionText:  "Item removed from cart",
          toastificationType: ToastificationType.success
        );
      }
      else {
        Tostification.tostification(Get.context!,
          descriptionText:  result?.data["error"].toString() ?? "",
          toastificationType: ToastificationType.error
        );
      }
    } on DioException catch(error) {
      Tostification.tostification(Get.context!,
        descriptionText:  error.response?.data["error"].toString() ?? "",
        toastificationType: ToastificationType.error
      );
    } catch(error) {
      Tostification.tostification(Get.context!,
        descriptionText: error.toString(),
        toastificationType: ToastificationType.error
      );
    }
  }

  void updateProductQuantity(String cartItemId, int quantity, int stockQuantity, int cartIndex, int itemIndex) async{
    try {
      if (quantity < 1) {
        Tostification.tostification(Get.context!,
          descriptionText: "Item quantity can't be less than 1",
          toastificationType: ToastificationType.error
        );
      }
      else if(quantity > stockQuantity) {
        Tostification.tostification(Get.context!,
            descriptionText: "Only $stockQuantity items is in stock",
            toastificationType: ToastificationType.error
        );
      }
      else {
        final result = await repository.updateCartItemQuantity(cartItemId, quantity);
        if(result != null && result.statusCode == 200) {
          cartItems[cartIndex].items[itemIndex].quantity = quantity;
          cartItems.refresh();
        }
        else {
          Tostification.tostification(Get.context!,
            descriptionText:  result?.data["error"].toString() ?? "",
            toastificationType: ToastificationType.error
          );
        }
      }
    } on DioException catch(error) {
      Tostification.tostification(Get.context!,
        descriptionText:  error.response?.data["error"].toString() ?? "",
        toastificationType: ToastificationType.error
      );
    } catch(error) {
      Tostification.tostification(Get.context!,
        descriptionText: error.toString(),
        toastificationType: ToastificationType.error
      );
    }
  }
}
