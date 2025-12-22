import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:moonit/app/global_widget/app_bar/home_page_app_bar.dart' show HomePageAppBar;
import 'package:moonit/app/global_widget/buttons/mi_elevated_button.dart';
import 'package:moonit/app/global_widget/mixins/common_operations.dart';
import 'package:moonit/app/modules/product_detail_page/local_widget/ImagesSlider.dart';
import 'package:moonit/app/modules/product_detail_page/local_widget/delivery_info_view.dart';
import 'package:moonit/app/modules/product_detail_page/local_widget/price_quantity_view.dart';
import 'package:moonit/app/modules/product_detail_page/local_widget/shops_detail.dart';
import 'package:moonit/app/modules/product_detail_page/local_widget/variant_view.dart';
import 'package:moonit/app/theams/app_colors.dart';

import '../controllers/product_detail_page_controller.dart';

class ProductDetailPageView extends GetView<ProductDetailPageController> with CommonOperations {
  const ProductDetailPageView({super.key});

  get divider => Divider(color: greyColor.withValues(alpha: 0.3), thickness: 1, height: 20);

  String get bottomButtonText {
    if(controller.selectedProduct.value?.status == "OUT_OF_STOCK") {
      return "Out of Stock";
    } else if(controller.isInCart.containsKey(controller.selectedProduct.value?.productId) && controller.isInCart[controller.selectedProduct.value?.productId ?? ""]!) {
      return "Go to Cart";
    } else {
      return "productDetailPage/addToCart".tr;
    }
  }

  Color get buttonTextColor {
    if(controller.selectedProduct.value?.status == "OUT_OF_STOCK") {
      return whiteColor;
    } else {
      return textPrimaryColor;
    }
  }

  Color get buttonBackgroundColor {
    if(controller.selectedProduct.value?.status == "OUT_OF_STOCK") {
      return bottomBarTabsColor;
    } else {
      return primaryColor;
    }
  }

  VoidCallback? onBottomButtonTap() {
    if(controller.selectedProduct.value?.status == "OUT_OF_STOCK") {
      return null;
    } else if(controller.isInCart.containsKey(controller.selectedProduct.value?.productId) && controller.isInCart[controller.selectedProduct.value?.productId ?? ""]!) {
      return () => {};
    } else {
      return () => controller.onAddToCart();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => SafeArea(
      child: Scaffold(
        backgroundColor: scaffoldBackgroundColor,
        appBar: PreferredSize(
            preferredSize: Size.fromHeight(Get.height * 0.11),
            child: HomePageAppBar(
              dropDownItems: controller.dropDownItems,
              dropDownValue: controller.dropDownValue.value,
              onDropDownValueChange: controller.onDropDownValueChange,
            )),
        body: (controller.inDataLoading.value) ? Center(child: CircularProgressIndicator()) : SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShopsDetail(
                  product: controller.product.value,
                  onShopTap: controller.onShopTap
                ),
                ImagesSlider(
                  product: controller.selectedProduct.value ?? controller.product.value,
                  sliderIndex: controller.sliderIndex.value,
                  onSliderPageChange: controller.onSliderPageChange,
                  carouselController: controller.carouselController,
                ),
                if((controller.selectedProduct.value?.media.length ?? 0) > 0 && (controller.selectedProduct.value?.media.length ?? 0) != 1)
                  Center(
                    child: DotsIndicator(
                      dotsCount: controller.selectedProduct.value?.media.length ?? 0,
                      position: double.parse(controller.sliderIndex.value.toString()),
                      decorator: DotsDecorator(
                        size: const Size.square(7),
                        activeSize: const Size(24, 14),
                        activeShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25.0)),
                        activeColor: textPrimaryColor
                      ),
                    ),
                  ),
                if(controller.product.value.hasVariants)
                  VariantView(
                    product: controller.product.value,
                    selectedIndex: controller.selectedIndex.value,
                    changeSelectedProduct: controller.changeSelectedProduct,
                    selectedColor: controller.selectedProduct.value?.features?.colors.first ?? "",
                  ),
                divider,
                PriceQuantityView(
                  product: controller.product.value,
                  productQuantity: controller.productQuantity.value,
                  onProductQuantityDecrease: controller.onProductQuantityDecrease,
                  onProductQuantityIncreases: controller.onProductQuantityIncreases
                ),
                divider,
                DeliveryInfoView(divider: divider)
              ],
            )),
        bottomNavigationBar: (controller.inDataLoading.value) ? SizedBox() : Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: MIElevatedButton(
                onPressed: onBottomButtonTap(),
                minHeight: 45,
                isSaving: controller.isSubmitting.value,
                color: buttonBackgroundColor,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40)
                ),
                child: Text(bottomButtonText, style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: buttonTextColor
                ))
            )
        ),
      ),
    ));
  }
}
