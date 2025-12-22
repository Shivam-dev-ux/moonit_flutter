import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:moonit/app/data/models/products/product_model.dart';
import 'package:moonit/app/global_widget/buttons/mi_elevated_button.dart';
import 'package:moonit/app/global_widget/mixins/common_operations.dart';
import 'package:moonit/app/theams/app_colors.dart';
import 'package:moonit/app/utils/image_const/image_constant.dart';
import 'package:shimmer/shimmer.dart';

class ProductCard extends StatelessWidget with CommonOperations {
  final ProductModel product;
  final Function onShopNameClick;

  const ProductCard({
    super.key,
    required this.product,
    required this.onShopNameClick
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: greyColor.withValues(alpha: 0.4), width: 0.5)
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 0.7,
            child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(8)
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    (product.media.isNotEmpty) ? ClipRRect(
                        borderRadius: BorderRadius.all(Radius.circular(15)),
                        child: CachedNetworkImage(
                          imageUrl: product.media.first,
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
                          errorWidget: (context, url, error) => Image.asset(HomeImages.SHOP_STATIC_IMAGE, fit: BoxFit.cover)
                        )
                    ) : Image.asset(HomeImages.SHOP_STATIC_IMAGE, fit: BoxFit.cover),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: InkWell(
                        onTap: () => onShopNameClick(product.shopId),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.vertical(
                              bottom: Radius.circular(5),
                            ),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                darkColor.withValues(alpha: 0.0),
                                darkColor.withValues(alpha: 0.7),
                              ],
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.store, color: whiteColor),
                              SizedBox(width: 3),
                              Flexible(
                                child: Text(capitalizeWords(product.shopName),
                                  style: Theme.of(context).textTheme.titleSmall?.copyWith(color: whiteColor),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis
                                ),
                              )
                            ],
                          ).paddingOnly(left: 5, right: 5),
                        ),
                      ),
                    )
                  ],
                )
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0).copyWith(bottom: 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Flexible(
                    child: Text(product.name,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: greyColor,
                          fontWeight: FontWeight.w500
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  // SizedBox(height: 5),
                  // Flexible(
                  //   child: Text(product.description,
                  //     style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  //         color: greyColor,
                  //         fontWeight: FontWeight.w400
                  //     ),
                  //     maxLines: 2,
                  //     overflow: TextOverflow.ellipsis,
                  //   ),
                  // ),
                  SizedBox(height: 5),
                  Flexible(
                      child: RichText(
                          text: TextSpan(
                              children: [
                                TextSpan(text: "₹ ",
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                        color: textPrimaryColor,
                                        fontWeight: FontWeight.w400)),
                                ((product.discountPrice ?? 0) > 0) ? TextSpan(
                                    text: "${product.discountPrice}",
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                        color: textPrimaryColor,
                                        fontWeight: FontWeight.w400)
                                ) : TextSpan(),
                                WidgetSpan(child: SizedBox(width: ((product.discountPrice ?? 0) > 0) ? 5 : 0)),
                                TextSpan(
                                    text: product.effectivePrice.toStringAsFixed(2),
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                        color: textPrimaryColor,
                                        fontWeight: FontWeight.w400,
                                        fontSize: ((product.discountPrice ?? 0) > 0) ? 12 : 16,
                                        decoration: ((product.discountPrice ?? 0) > 0) ? TextDecoration.lineThrough : TextDecoration.none
                                    )
                                ),
                              ]
                          ))
                    // Text("₹ ${product.effectivePrice}",
                    //   style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    //       color: textPrimaryColor,
                    //       fontWeight: FontWeight.w400
                    //   ),
                    //   maxLines: 1,
                    //   overflow: TextOverflow.ellipsis,
                    // ),
                  ),
                  MIElevatedButton(
                    color: secondaryColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(100)),
                        side: BorderSide(color: yellowPaletteColor)),
                    onPressed: () {},
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.shopping_bag_outlined, color: textDarkColor, size: 20),
                        SizedBox(width: 5),
                        Text("productCard/addToCart".tr,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              color: textDarkColor
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}