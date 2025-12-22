import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:moonit/app/theams/app_colors.dart';
import 'package:moonit/app/utils/image_const/image_constant.dart';

class ShopAndProductFilter extends StatelessWidget {
  final bool isShowingShop;
  final Function getProducts;
  final Function getShops;

  const ShopAndProductFilter({
    super.key,
    required this.isShowingShop,
    required this.getProducts,
    required this.getShops
  });

  containerCLick(int index) {
    if(index == 0) {
      return getShops("clothing_topwear");
    } else {
      return getProducts();
    }
  }

  Color outerContainerBackground(int index) {
    if(index == 0) {
      return (isShowingShop) ? primaryColor : Colors.transparent;
    } else {
      return (isShowingShop) ? Colors.transparent : secondaryColor;
    }
  }

  Color innerContainerBackground(int index) {
    if(index == 0) {
      return textPrimaryColor;
    } else {
      return yellowPaletteColor;
    }
  }

  Color interContainerBackground(int index) {
    if(index == 0) {
      return (isShowingShop) ? scaffoldBackgroundColor : primaryColor;
    } else {
      return (isShowingShop) ? secondaryColor : scaffoldBackgroundColor;
    }
  }

  Color innerContainerTextColor(int index) {
    if(index == 0) {
      return (isShowingShop) ? textPrimaryColor : textDarkColor;
    } else {
      return (isShowingShop) ? textDarkColor : secondaryColor;
    }
  }

  String label(index) {
    if(index == 0) {
      return "Shops";
    } else {
      return "Products";
    }
  }

  clickableContainer(int index) {
    return InkWell(
        onTap: () => containerCLick(index),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
          decoration: BoxDecoration(
            color: outerContainerBackground(index),
            border: Border.all(color: innerContainerBackground(index), width: 1),
            borderRadius: BorderRadius.circular(40),
          ),
          child: Row(
            children: [
              Container(
                  height: 30,
                  width: 30,
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                      border: Border.all(color: whiteColor, width: 1),
                      borderRadius: BorderRadius.circular(40),
                      image: DecorationImage(image: AssetImage(LoginImages.LOGIN_IMAGE), fit: BoxFit.cover)
                  )),
              SizedBox(width: 10),
              Container(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: interContainerBackground(index),
                    border: Border.all(color: innerContainerBackground(index)),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Text(label(index),
                    style: Theme.of(Get.context!).textTheme.bodySmall?.copyWith(
                      color: innerContainerTextColor(index),
                      fontWeight: FontWeight.w600),
                  )
              )
            ],
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        clickableContainer(0),
        clickableContainer(1)
      ],
    );
  }
}