import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:moonit/app/data/models/shops/shop.dart';
import 'package:moonit/app/theams/app_colors.dart';
import 'package:moonit/app/utils/image_const/image_constant.dart';

class ShopCard extends StatelessWidget {
  final String shopName;
  final String shopDescription;
  final String shopLocation;
  final String shopImage;
  final String shopDiscount;
  final int index;
  final Function onCardClick;
  final Shop shop;

  const ShopCard({
    super.key,
    required this.shopName,
    required this.shopDescription,
    required this.shopLocation,
    required this.shopImage,
    required this.shopDiscount,
    required this.index,
    required this.onCardClick,
    required this.shop
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onCardClick(shop.shopId),
      child: Container(
        key: Key(shop.shopId),
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: greyColor.withValues(alpha: 0.4), width: 0.5)
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: Container(
                // width: Get.width,
                  decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(image: AssetImage(HomeImages.SHOP_IMAGE), fit: BoxFit.cover)
                  ),
                  child: Align(
                      alignment: Alignment.bottomRight,
                      child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                              color: textPrimaryColor,
                              borderRadius: BorderRadius.only(bottomRight: Radius.circular(8), topLeft: Radius.circular(8))
                          ),
                          child: Text("shopCard/percentage".trParams({"percentage": shopDiscount}),
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(color: whiteColor, fontWeight: FontWeight.w500),
                          )))
              ),
            ),
            SizedBox(height: 5),
            Text(shopName,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: greyColor,
                  fontWeight: FontWeight.w500
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 5),
            Text(shopDescription,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: greyColor,
                  fontWeight: FontWeight.w400
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 5),
            Flexible(
              child: Row(
                children: [
                  Icon(Icons.near_me, size: 13),
                  SizedBox(width: 5),
                  Flexible(
                    child: Text(shopLocation,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: greyColor,
                          fontWeight: FontWeight.w500
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}