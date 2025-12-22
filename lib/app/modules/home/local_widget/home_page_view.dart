import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:moonit/app/global_widget/shimmer/filtering_shop_by_category_shimmer.dart';
import 'package:moonit/app/global_widget/shimmer/header_categories_shimmer.dart';
import 'package:moonit/app/global_widget/shimmer/offer_slider_shimmer.dart';
import 'package:moonit/app/global_widget/shimmer/shop_product_filter_shimmer.dart';
import 'package:moonit/app/global_widget/shimmer/trending_shop_shimmer.dart';
import 'package:moonit/app/modules/home/controllers/home_controller.dart';
import 'package:moonit/app/global_widget/filters/category_filter.dart';
import 'package:moonit/app/modules/home/local_widget/header_categories.dart';
import 'package:moonit/app/modules/home/local_widget/offer_slider.dart';
import 'package:moonit/app/modules/home/local_widget/shop_and_product_filter.dart';
import 'package:moonit/app/modules/home/local_widget/shop_and_product_filter_view.dart';
import 'package:moonit/app/modules/home/local_widget/trending_stores.dart';
import 'package:moonit/app/theams/app_colors.dart';
import 'package:moonit/app/utils/image_const/image_constant.dart';

class HomePageView extends GetView<HomeController> {
  const HomePageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => (controller.isLoading.value) ? ListView(children: [
      OfferSliderShimmer(),
      HeaderCategoriesShimmer(),
      TrendingShopShimmer(),
      ShopProductFilterShimmer(),
      FilterShopByCategoryShimmer()
    ]) : ListView(
        children: [
          SizedBox(height: 10),
          OfferSlider(
            offerImage: [LoginImages.LOGIN_IMAGE, LoginImages.CAROUSEL_FIRST, LoginImages.CAROUSEL_SECOND, LoginImages.LOGIN_IMAGE, LoginImages.CAROUSEL_FIRST],
            carouselCurrentIndex: controller.carouselCurrentIndex.value,
            onCarouselImageChange: controller.onCarouselImageChange
          ),
          HeaderCategories(
            categoryImages: controller.categoryImages,
            topLevelCategoryList: controller.topLevelCategoryList,
            onHeaderCategoryTap: controller.onHeaderCategoryTap
          ),
          InkWell(
            onTap: () => controller.getShopByCategory(controller.topLevelCategoryList.first.id),
            child: Center(child: Text("home/trendingStore".tr, style: Theme.of(context).textTheme.headlineSmall))
          ),
          TrendingStores(
            isShopAndProductFilterLoading: controller.isShopFilterLoading.value,
            shopByCategory: controller.shopByCategory["clothing_topwear"],
            onSingleShopTap: controller.onSingleShopTap,
          ),
          DotsIndicator(
            dotsCount: 5,
            position: double.parse(controller.carouselCurrentIndex.value.toString()),
            decorator: DotsDecorator(
              size: const Size.square(7),
              activeSize: const Size(24, 14),
              activeShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25.0)),
              activeColor: textPrimaryColor
            ),
          ),
          SizedBox(height: 16),
          ShopAndProductFilter(
              getShops: controller.getShopByCategory,
              getProducts: controller.getProducts,
              isShowingShop: controller.isShowingShop.value
          ),
          if(controller.isShowingShop.value)
            CategoryFilter(
              topLevelCategoryList: controller.topLevelCategoryList,
              selectedCategory: controller.selectedCategory.value,
              categoryImages: controller.categoryImages,
              getShopByCategory: controller.getShopByCategory
            ),
          ShopAndProductFilterView(
            selectedCategory: controller.selectedCategory.value,
            isShopAndProductFilterLoading: controller.isShopFilterLoading.value || controller.isProductFilterLoading.value,
            isShowingShop: controller.isShowingShop.value,
            productList: controller.productList,
            shopByCategory: controller.shopByCategory,
            onSingleShopTap: controller.onSingleShopTap,
            onProductClick: controller.onProductClick
          ),
          if(!controller.isShopFilterLoading.value
            && ((controller.isShowingShop.value && ((controller.shopByCategory[controller.selectedCategory.value]?.shops.length ?? 0) > 6))
            || (!controller.isShowingShop.value && controller.productList.length > 6)))
            Align(
              alignment: Alignment.center,
              child: InkWell(
                onTap: controller.onExploreMoreTap,
                child: Container(
                  decoration: BoxDecoration(
                    color: secondaryColor,
                    border: Border.all(color: yellowPaletteColor),
                    borderRadius: BorderRadius.all(Radius.circular(24))
                  ),
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  child: Text("home/exploreMore".tr),
                ),
              ),
            ),
          SizedBox(height: 10)
        ]));
  }
}