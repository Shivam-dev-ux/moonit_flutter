import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:moonit/app/data/models/shops/category_model.dart';

import '../../theams/app_colors.dart';

class CategoryFilter extends StatelessWidget {
  final List<CategoryModel> topLevelCategoryList;
  final Function getShopByCategory;
  final String  selectedCategory;
  final List<String> categoryImages;

  const CategoryFilter({
    super.key,
    required this.topLevelCategoryList,
    required this.getShopByCategory,
    required this.selectedCategory,
    required this.categoryImages
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 15),
        Center(child: Text("home/pickYourCategory".tr, style: Theme.of(context).textTheme.headlineSmall)),
        SizedBox(height: 15),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SizedBox(
            height: Get.height * 0.1,
            child: GridView.builder(
              physics: BouncingScrollPhysics(),
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: topLevelCategoryList.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1,
              ),
              itemBuilder: (context, index) {
                CategoryModel categoryModel = topLevelCategoryList[index];
                return InkWell(
                  onTap: () => getShopByCategory(categoryModel.id),
                  child: Container(
                    decoration: BoxDecoration(
                        color: (categoryModel.id == selectedCategory) ? categoryBackGroundColor : Colors.transparent,
                        borderRadius: BorderRadius.circular(10) ,
                        border: Border.all(color: (categoryModel.id == selectedCategory) ? categoryBoarderColor : Colors.transparent, width: 1)
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Stack(
                            children: [
                              Align(
                                alignment: Alignment.center,
                                child: Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                        color: categoryBackGroundColor,
                                        shape: BoxShape.circle
                                    )
                                ),
                              ),
                              Center(child: Image.asset(categoryImages[(index%5).ceil()], fit: BoxFit.cover)),
                            ],
                          ),
                        ),
                        Text(topLevelCategoryList[index].name,
                          style: Theme.of(context).textTheme.labelMedium,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 5)
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        SizedBox(height: 16),
      ],
    );
  }
}