import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:moonit/app/library/overlapped_carousel/overlapped_carousel.dart' show OverlappedCarousel;
import 'package:moonit/app/theams/app_colors.dart';

class OfferSlider extends StatelessWidget {
  final List<String> offerImage;
  final int carouselCurrentIndex;
  final void Function(int) onCarouselImageChange;

  const OfferSlider({
    super.key,
    required this.offerImage,
    required this.carouselCurrentIndex,
    required this.onCarouselImageChange
  });

  Widget offerContainer(int index) {
    return InkWell(
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        image: DecorationImage(image: AssetImage(offerImage[index]), fit: BoxFit.cover)
      )),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 300,
          child: OverlappedCarousel(
            widgets: List.generate(offerImage.length, (index) {
              return offerContainer(index);
            }).toList(),
            onCarouselImageChange: onCarouselImageChange,
            currentIndex: carouselCurrentIndex,
            onClicked: (index) {},
            obscure: 0.2,
            skewAngle: 0.1,
          ),
        ),
        DotsIndicator(
          dotsCount: 5,
          position: double.parse(carouselCurrentIndex.toString()),
          decorator: DotsDecorator(
              size: const Size.square(7),
              activeSize: const Size(24, 14),
              activeShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25.0)),
              activeColor: textPrimaryColor
          ),
        ),
      ],
    );
  }
}