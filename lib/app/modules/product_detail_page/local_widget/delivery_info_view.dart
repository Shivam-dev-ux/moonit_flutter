import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:moonit/app/utils/image_const/image_constant.dart';

  class DeliveryInfoView extends StatelessWidget {
  final Widget divider;

  const DeliveryInfoView({
    super.key,
    required this.divider
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              children: [
                Container(
                  height: 40,
                  width: 50,
                  decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage(ProductImages.PRODUCT_DELIVERY_IMAGE), fit: BoxFit.fill)
                  )),
                SizedBox(height: 5),
                Text("productDetailPage/deliveryInfo".tr,
                  style: Theme.of(context).textTheme.bodySmall)
              ],
            ),
            Column(
              children: [
                Container(
                  height: 40,
                  width: 60,
                  decoration: BoxDecoration(image: DecorationImage(image: AssetImage(ProductImages.MINUTE_DELIVERY_IMAGE), fit: BoxFit.fill))),
                SizedBox(height: 5),
                Text("productDetailPage/returnInfo".tr,
                  style: Theme.of(context).textTheme.bodySmall)
              ],
            )
          ]),
        divider,
        Text("productDetailPage/productDeliveryInfo".tr, style: Theme.of(context).textTheme.titleLarge).paddingSymmetric(horizontal: 16),
        Text("productDetailPage/doorStepInfo".tr, style: Theme.of(context).textTheme.bodySmall).paddingSymmetric(horizontal: 16)
      ],
    );
  }
}