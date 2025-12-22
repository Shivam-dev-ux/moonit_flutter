import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import 'package:get/get.dart';
import 'package:moonit/app/global_widget/app_bar/home_page_app_bar.dart';
import 'package:moonit/app/global_widget/card/product_card.dart';
import 'package:moonit/app/global_widget/infinite_scroll_wrapper.dart';
import 'package:moonit/app/global_widget/loader.dart';
import 'package:moonit/app/global_widget/mixins/common_operations.dart';
import 'package:moonit/app/global_widget/shimmer/shop_and_product_card.dart';
import 'package:moonit/app/theams/app_colors.dart';

import '../controllers/product_category_page_controller.dart';

class ProductCategoryPageView extends GetView<ProductCategoryPageController> with CommonOperations {
  const ProductCategoryPageView({super.key});
  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
        appBar: PreferredSize(
            preferredSize: Size.fromHeight(Get.height * 0.11),
            child: HomePageAppBar(
              dropDownItems: controller.dropDownItems,
              dropDownValue: controller.dropDownValue.value,
              onDropDownValueChange: controller.onDropDownValueChange,
            )),
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16).copyWith(bottom: 0),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: textDarkColor, width: 1)
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("productList/filters".tr),
                        Icon(Icons.filter_list_rounded)
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
                child: GridView.builder(
                  physics: BouncingScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: (controller.productList.isEmpty) ? 6 : controller.productList.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 0.49
                  ),
                  padding: EdgeInsets.all(16),
                  itemBuilder: (BuildContext context, int index) {
                    if(controller.isLoadingProductsDetails.value) return ShopAndProductCard();
                    return InfiniteScrollWrapper(
                      fetchNextPageData: () {
                        SchedulerBinding.instance.addPostFrameCallback((duration) => controller.fetchNextPage(index));
                      },
                      child: InkWell(
                        onTap: () => controller.onProductClick(controller.productList[index]),
                        child: ProductCard(
                          product: controller.productList[index],
                          onShopNameClick: controller.onSingleShopTap
                        ),
                      ),
                    );
                  },
                )
            ),
            SliverToBoxAdapter(
              child: Loader(
                isLoading: controller.isLoading,
              ),
            ),
          ],
        )
    ));
  }
}
