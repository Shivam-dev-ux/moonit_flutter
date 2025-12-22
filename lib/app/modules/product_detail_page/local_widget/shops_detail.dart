import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';
import 'package:moonit/app/data/models/products/product_model.dart';
import 'package:moonit/app/global_widget/mixins/common_operations.dart';
import 'package:moonit/app/theams/app_colors.dart';

class ShopsDetail extends StatelessWidget with CommonOperations {
  final ProductModel product;
  final Function onShopTap;

  const ShopsDetail({
    super.key,
    required this.product,
    required this.onShopTap
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        children: [
          Container(
              padding: EdgeInsets.only(top: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () => onShopTap(product.shopId),
                    child: Row(
                      children: [
                        Icon(Icons.store, color: textPrimaryColor),
                        SizedBox(width: 3),
                        Text(capitalizeWords(product.shopName),
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(color: textDarkColor, fontWeight: FontWeight.w500),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        )
                      ],
                    ),
                  ),
                  StarRating(
                    rating: product.rating,
                    allowHalfRating: true,
                    filledIcon: Icons.star_rounded,
                    halfFilledIcon: Icons.star_half_rounded,
                    emptyIcon: Icons.star_border_rounded,
                    color: secondaryColor,
                    borderColor: Colors.grey
                  )])
          ),
          SizedBox(height: 8),
          Text(product.description,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: textDarkColor,
                  letterSpacing: 0.2,
                  wordSpacing: 0.2,
                  fontSize: 14,
                  fontWeight: FontWeight.w400),
              maxLines: 5),
        ],
      ),
    );
  }
}