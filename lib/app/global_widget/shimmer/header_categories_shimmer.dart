import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:moonit/app/theams/app_colors.dart';
import 'package:shimmer/shimmer.dart';

class HeaderCategoriesShimmer extends StatelessWidget {
  const HeaderCategoriesShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
      child: SizedBox(
        height: Get.height * 0.28,
        child: GridView.builder(
          physics: BouncingScrollPhysics(),
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          itemCount: 8,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            return Shimmer.fromColors(
              baseColor: shimmerHighlightColor,
              highlightColor: shimmerBaseColor,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: shimmerEmptyBoxColor
                ),
                height: Get.height * 0.14,
                width: 100
              ),
            );
          },
        ),
      ),
    );
  }
}