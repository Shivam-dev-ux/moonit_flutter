import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:moonit/app/global_widget/shimmer/shop_and_product_card.dart';

class TrendingShopShimmer extends StatelessWidget {
  const TrendingShopShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: Get.height * 0.35,
        child: GridView.builder(
            physics: BouncingScrollPhysics(),
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemCount: 6,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.5
            ),
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemBuilder: (BuildContext context, int index) {
              return ShopAndProductCard();
            }
        )
    );
  }
}