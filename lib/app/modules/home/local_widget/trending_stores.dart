import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:moonit/app/data/models/shops/shops_by_category.dart';
import 'package:moonit/app/global_widget/card/shop_card.dart';
import 'package:moonit/app/global_widget/mixins/common_operations.dart';
import 'package:moonit/app/global_widget/shimmer/shop_and_product_card.dart';

class TrendingStores extends StatelessWidget with CommonOperations {
  final ShopsByCategory? shopByCategory;
  final bool isShopAndProductFilterLoading;
  final Function onSingleShopTap;

  const TrendingStores({
    super.key,
    required this.shopByCategory,
    required this.isShopAndProductFilterLoading,
    required this.onSingleShopTap
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Get.height * 0.35,
      child: GridView.builder(
          physics: BouncingScrollPhysics(),
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          itemCount: (isShopAndProductFilterLoading) ? 4 : shopByCategory?.shops.length ?? 0,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.5
          ),
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          itemBuilder: (BuildContext context, int index) {
            if(isShopAndProductFilterLoading) return ShopAndProductCard();
            return ShopCard(
                index: index,
                shop: shopByCategory!.shops[index],
                onCardClick: onSingleShopTap,
                shopDescription: "Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet",
                shopDiscount: "20",
                shopImage: "",
                shopLocation: "Vijay Nagar, Indore",
                shopName: capitalizeWords(shopByCategory?.shops[index].shopName ?? "")
            );
          }
      )
    );
  }
}