import 'package:flutter/material.dart';
import 'package:moonit/app/data/models/shops/category_model.dart';
import 'package:moonit/app/theams/app_colors.dart';

class HeaderCategories extends StatelessWidget {
  final List<String> categoryImages;
  final Function onHeaderCategoryTap;
  final List<CategoryModel> topLevelCategoryList;

  const HeaderCategories({
    super.key,
    required this.categoryImages,
    required this.onHeaderCategoryTap,
    required this.topLevelCategoryList
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8).copyWith(bottom: 16),
      child: GridView.builder(
        physics: BouncingScrollPhysics(),
        shrinkWrap: true,
        itemCount: topLevelCategoryList.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1,
        ),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () => onHeaderCategoryTap(topLevelCategoryList[index].id),
            child: Container(
              decoration: BoxDecoration(
                  color: categoryBackGroundColor,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: categoryBoarderColor, width: 1)
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Flexible(child: Image.asset(categoryImages[(index%5).ceil()], fit: BoxFit.cover)),
                  Text(topLevelCategoryList[index].name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}