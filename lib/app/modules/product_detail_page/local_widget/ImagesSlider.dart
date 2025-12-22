import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:moonit/app/data/models/products/product_model.dart';
import 'package:moonit/app/theams/app_colors.dart';
import 'package:moonit/app/utils/image_const/image_constant.dart';
import 'package:shimmer/shimmer.dart';

class ImagesSlider extends StatelessWidget {
  final ProductModel product;
  final int sliderIndex;
  final Function(int, CarouselPageChangedReason) onSliderPageChange;
  final CarouselSliderController carouselController;

  const ImagesSlider({
    super.key,
    required this.product,
    required this.sliderIndex,
    required this.onSliderPageChange,
    required this.carouselController
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          color: lightGreyContainerBackground,
          width: Get.width,
          child: (product.media.isNotEmpty) ? CarouselSlider(
            carouselController: carouselController,
            items: List.generate(
              product.media.length,
              (index) => CachedNetworkImage(
                imageUrl: product.media[index] ?? "",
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
                // errorWidget: (context, url, error) => Image.asset(HomeImages.SHOP_STATIC_IMAGE, fi
                errorWidget: (context, url, error) => Icon(Icons.error, size: 30),
              )
            ),
            options: CarouselOptions(
              aspectRatio: 0.8,
              enableInfiniteScroll: true,
              viewportFraction: 1,
              onPageChanged: onSliderPageChange,
              autoPlay: (product.media.length == 1) ? false : true,
            )
          ) : Image.asset(HomeImages.SHOP_STATIC_IMAGE, width: Get.width, height: Get.width),
        ),
      ],
    );
  }
}
