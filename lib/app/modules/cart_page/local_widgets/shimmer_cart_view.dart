import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:moonit/app/theams/app_colors.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerCartView extends StatelessWidget {
  const ShimmerCartView({super.key});

  Widget shimmerContainer(double height, double width) {
    return Shimmer.fromColors(
      baseColor: shimmerBaseColor,
      highlightColor: shimmerHighlightColor,
      child: Container(
        height: height,
        width: width,
        color: shimmerBaseColor,
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          shimmerContainer(20, 100),
          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              shimmerContainer(20, 150),
              shimmerContainer(20, 80),
            ],
          ),
          SizedBox(height: 10,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              shimmerContainer(20, 120),
              shimmerContainer(20, 100),
            ],
          ),
          SizedBox(height: 10,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              shimmerContainer(20, 135),
              shimmerContainer(20, 80),
            ],
          ),
          SizedBox(height: 20,),
          Shimmer.fromColors(
            baseColor: shimmerBaseColor,
            highlightColor: shimmerHighlightColor,
            child: Container(
              height: 45,
              width: double.infinity,
              decoration: BoxDecoration(
                color: shimmerBaseColor,
                borderRadius: BorderRadius.circular(45)
              ),
            )
          ),
          SizedBox(height: 40,),
          ...List.generate(
            4,
            (_) => Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Shimmer.fromColors(
                    baseColor: shimmerBaseColor,
                    highlightColor: shimmerHighlightColor,
                    child: Container(
                      height: 100,
                      width: 100,
                      color: shimmerBaseColor,
                    )
                ),
                SizedBox(width: 12,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    shimmerContainer(25, 200),
                    SizedBox(height: 8,),
                    shimmerContainer(25, 150),
                    SizedBox(height: 8,),
                    shimmerContainer(25, 100),
                  ],
                )
              ],
            ).paddingOnly(bottom: 10)
          )
        ],
      ),
    );
  }
}
