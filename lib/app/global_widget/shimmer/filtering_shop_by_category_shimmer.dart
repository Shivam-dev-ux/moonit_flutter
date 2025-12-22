import 'package:flutter/material.dart';
import 'package:moonit/app/global_widget/shimmer/shop_and_product_card.dart';

class FilterShopByCategoryShimmer extends StatelessWidget {
  const FilterShopByCategoryShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
        physics: BouncingScrollPhysics(),
        shrinkWrap: true,
        itemCount: 6,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 0.7
        ),
        padding: EdgeInsets.all(16),
      itemBuilder: (BuildContext context, int index) => ShopAndProductCard());
  }
}