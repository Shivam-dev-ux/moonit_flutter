import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:moonit/app/theams/app_colors.dart';
import 'package:shimmer/shimmer.dart';

class ShopAndProductCard extends StatelessWidget {
  const ShopAndProductCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: shimmerHighlightColor,
      highlightColor: shimmerBaseColor,
      child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: shimmerEmptyBoxColor
          ),
          height: Get.height * 0.35
      ),
    );
  }
}