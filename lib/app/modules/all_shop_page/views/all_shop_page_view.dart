import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:moonit/app/data/models/shops/shop.dart';
import 'package:moonit/app/global_widget/app_bar/home_page_app_bar.dart';
import 'package:moonit/app/global_widget/card/shop_card.dart';
import 'package:moonit/app/global_widget/filters/category_filter.dart';
import 'package:moonit/app/global_widget/mixins/common_operations.dart';
import 'package:moonit/app/global_widget/shimmer/shop_and_product_card.dart';
import 'package:moonit/app/utils/image_const/image_constant.dart';

import '../controllers/all_shop_page_controller.dart';

class AllShopPageView extends GetView<AllShopPageController> with CommonOperations {
  const AllShopPageView({super.key});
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
            // SliverToBoxAdapter(
            //   child: Padding(
            //     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16).copyWith(bottom: 0),
            //     child: Align(
            //       alignment: Alignment.centerRight,
            //       child: Container(
            //         padding: EdgeInsets.symmetric(vertical: 4, horizontal: 16),
            //         decoration: BoxDecoration(
            //             borderRadius: BorderRadius.circular(20),
            //             border: Border.all(color: textDarkColor, width: 1)
            //         ),
            //         child: Row(
            //           mainAxisSize: MainAxisSize.min,
            //           children: [
            //             Text("productList/filters".tr),
            //             Icon(Icons.filter_list_rounded)
            //           ],
            //         ),
            //       ),
            //     ),
            //   ),
            // ),
            SliverToBoxAdapter(
                child: CategoryFilter(
                    topLevelCategoryList: controller.topLevelCategoryList,
                    selectedCategory: controller.selectedCategory.value,
                    categoryImages: [HomeImages.TOP_WEAR, HomeImages.BOTTOM_WEAR, HomeImages.DRESS, HomeImages.ETHNIC_WEAR, HomeImages.FOOT_WEAR],
                    getShopByCategory: controller.getShopByCategory
                )
            ),
            SliverToBoxAdapter(
                child: GridView.builder(
                    physics: BouncingScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: (controller.isShopAndProductFilterLoading.value)
                        ? 6 : controller.shopByCategory[controller.selectedCategory.value]?.shops.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 0.55
                    ),
                    padding: EdgeInsets.all(16),
                    itemBuilder: (BuildContext context, int index) {
                      Shop? shop = controller.shopByCategory[controller.selectedCategory.value]?.shops[index];
                      if(controller.isShopAndProductFilterLoading.value) return ShopAndProductCard();
                      return ShopCard(
                          index: index,
                          shop: shop!,
                          onCardClick: controller.onSingleShopTap,
                          shopDescription: "Lorem ipsum dolor sit amet",
                          shopDiscount: "20",
                          shopImage: "",
                          shopLocation: "Vijay Nagar, Indore",
                          shopName: capitalizeWords(shop.shopName)
                      );
                    }
                )),
            // SliverToBoxAdapter(
            //   child: Loader(
            //     isLoading: controller.isLoading,
            //   ),
            // ),
          ],
        )
    ));
  }
}
