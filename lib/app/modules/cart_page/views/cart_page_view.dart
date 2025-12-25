import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:moonit/app/modules/cart_page/local_widgets/cart_product_card.dart';
import 'package:moonit/app/modules/cart_page/local_widgets/order_summary.dart';
import 'package:moonit/app/modules/cart_page/local_widgets/shimmer_cart_view.dart';
import 'package:moonit/app/theams/app_colors.dart';

import '../controllers/cart_page_controller.dart';

class CartPageView extends GetView<CartPageController> {
  const CartPageView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Cart"),
        backgroundColor: containerBackgroundColor,
        elevation: 1,
      ),
      body: Obx(
        () => SingleChildScrollView(
          padding: EdgeInsets.only(top: 10, bottom: 60),
          child: (controller.isGettingCartData.value) ? ShimmerCartView() : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OrderSummary(),
              CartProductCard(
                carts: controller.cartItems,
                removeItemFromCart: controller.removeItemFromCart,
                updateCartItemQuantity: controller.updateProductQuantity,
              ),
            ],
          ),
        )
      ),
    );
  }
}
