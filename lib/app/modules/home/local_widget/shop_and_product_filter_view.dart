import 'package:flutter/material.dart';
import 'package:moonit/app/data/models/products/product_model.dart';
import 'package:moonit/app/data/models/shops/shops_by_category.dart';
import 'package:moonit/app/global_widget/card/product_card.dart';
import 'package:moonit/app/global_widget/card/shop_card.dart';
import 'package:moonit/app/global_widget/mixins/common_operations.dart';
import 'package:moonit/app/global_widget/shimmer/shop_and_product_card.dart';

class ShopAndProductFilterView extends StatelessWidget with CommonOperations {
  final bool isShopAndProductFilterLoading;
  final bool isShowingShop;
  final Map<String, ShopsByCategory> shopByCategory;
  final String selectedCategory;
  final List<ProductModel> productList;
  final Function onSingleShopTap;
  final Function onProductClick;

  const ShopAndProductFilterView({
    super.key,
    required this.isShopAndProductFilterLoading,
    required this.isShowingShop,
    required this.shopByCategory,
    required this.selectedCategory,
    required this.productList,
    required this.onSingleShopTap,
    required this.onProductClick
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: BouncingScrollPhysics(),
      shrinkWrap: true,
      itemCount: (isShopAndProductFilterLoading) ? 4 : isShowingShop
          ? shopByCategory[selectedCategory]?.shops.length ?? 0
          : (productList.length < 6) ? productList.length : 6,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: (isShowingShop) ? 0.7 : 0.5
      ),
      padding: EdgeInsets.all(16),
      itemBuilder: (BuildContext context, int index) {
        if(isShowingShop) {
          if(isShopAndProductFilterLoading) return ShopAndProductCard();
          return ShopCard(
              index: index,
              shop: shopByCategory[selectedCategory]!.shops[index],
              onCardClick: onSingleShopTap,
              shopDescription: "Lorem ipsum dolor sit amet",
              shopDiscount: "20",
              shopImage: "",
              shopLocation: "Vijay Nagar, Indore",
              shopName: capitalizeWords(shopByCategory[selectedCategory]?.shops[index].shopName ?? "")
          );
        } else {
          if(isShopAndProductFilterLoading) return ShopAndProductCard();
          return InkWell(
            onTap: () => onProductClick(productList[index]),
            child: ProductCard(
              product: productList[index],
              onShopNameClick: onSingleShopTap
            ),
          );
        }
      },
    );
  }
}