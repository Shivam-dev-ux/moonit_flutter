import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:moonit/app/theams/app_colors.dart';
import 'package:shimmer/shimmer.dart';

class ShopProductFilterShimmer extends StatelessWidget {
  const ShopProductFilterShimmer({super.key});

  Widget shimmerContainer() {
    return Shimmer.fromColors(
      baseColor: shimmerHighlightColor,
      highlightColor: shimmerBaseColor,
      child: Container(
        height: 40,
        width: Get.width * 0.3,
        padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(40), color: shimmerEmptyBoxColor),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        shimmerContainer(),
        shimmerContainer()
      ],
    );
  }
}