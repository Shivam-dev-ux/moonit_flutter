import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:moonit/app/data/models/products/product_model.dart';
import 'package:moonit/app/theams/app_colors.dart';
import 'package:moonit/app/utils/image_const/image_constant.dart';
import 'package:shimmer/shimmer.dart';

class VariantView extends StatelessWidget {
  final String selectedColor;
  final ProductModel product;
  final int selectedIndex;
  final Function changeSelectedProduct;

  const VariantView({
    super.key,
    required this.selectedColor,
    required this.product,
    required this.changeSelectedProduct,
    required this.selectedIndex
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(text: TextSpan(
              text: "productDetailPage/colour".tr,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(color: textDarkColor),
              children: [
                TextSpan(
                  text: selectedColor,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(color: textDarkColor, fontWeight: FontWeight.w600)
                )
              ]
          )),
          SizedBox(height: 10),
          Row(
            children: List.generate(product.variants?.length ?? 0, (int index) {
              final productVariant = product.variants?[index];
              return Flexible(
                child: InkWell(
                  onTap: () => changeSelectedProduct(index),
                  child: Container(
                    width: Get.width * 0.2,
                    height: ((product.discountPrice ?? 0) > 0) ? Get.height * 0.2 : Get.height * 0.18,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: (selectedIndex == index) ? primaryColor : greyColor,
                        width: (selectedIndex == index) ? 2 : 1)
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AspectRatio(
                          aspectRatio: 0.8,
                          child: CachedNetworkImage(
                            imageUrl: productVariant?.media[0] ?? "",
                            fit: BoxFit.cover,
                            width: double.infinity,
                            placeholder: (context, url) => Shimmer.fromColors(
                              baseColor: shimmerHighlightColor,
                              highlightColor: shimmerBaseColor,
                              child: Container(
                                width: double.infinity,
                                height: double.infinity,
                                color: shimmerEmptyBoxColor,
                              ),
                            ),
                            errorWidget: (context, url, error) => Container(
                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
                              child: Image.asset(HomeImages.SHOP_STATIC_IMAGE, fit: BoxFit.fill))
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 4),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(productVariant?.features?.colors.first ?? ""),
                                ((product.discountPrice ?? 0) > 0) ? Flexible(
                                  child: Text("₹ ${productVariant?.discountPrice?.toStringAsFixed(2)}",
                                    style: Theme.of(context).textTheme.labelMedium?.copyWith(color: textPrimaryColor, fontWeight: FontWeight.w400),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis
                                  ),
                                ) : SizedBox(),
                                Flexible(
                                  child: Text("₹ ${product.effectivePrice.toStringAsFixed(2)}",
                                    maxLines: ((product.discountPrice ?? 0) > 0) ? 1 : 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                      color: textPrimaryColor,
                                      fontWeight: FontWeight.w400,
                                      fontSize: ((product.discountPrice ?? 0) > 0) ? 12 : 14,
                                      decoration: ((product.discountPrice ?? 0) > 0) ? TextDecoration.lineThrough : TextDecoration.none)),
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    )).paddingOnly(right: 8),
                )
              );
            })
          )]));
  }  
}