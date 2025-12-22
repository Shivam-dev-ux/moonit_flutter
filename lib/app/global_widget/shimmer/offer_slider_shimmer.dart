import 'package:flutter/material.dart';
import 'package:moonit/app/library/overlapped_carousel/overlapped_carousel.dart';
import 'package:moonit/app/theams/app_colors.dart';
import 'package:shimmer/shimmer.dart';

class OfferSliderShimmer extends StatelessWidget {
  const OfferSliderShimmer({super.key});

  Widget emptyBox(double h, double w) => Container(
    height: h,
    width: w,
    color: shimmerEmptyBoxColor,
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10,left: 20),
      child: Shimmer.fromColors(
        baseColor: shimmerHighlightColor,
        highlightColor: shimmerBaseColor,
        child: SizedBox(
          height: 300,
          child: OverlappedCarousel(
            widgets: List.generate(4, (index) {
              return emptyBox(300, double.infinity * 0.5);
            }).toList(),
            onCarouselImageChange: (_) {},
            currentIndex: 1,
            onClicked: (index) {},
            obscure: 0.2,
            skewAngle: 0.1,
          ),
        ),
      ),
    );
  }
}
