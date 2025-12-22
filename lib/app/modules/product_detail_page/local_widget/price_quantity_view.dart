import 'package:flutter/material.dart';
import 'package:moonit/app/data/models/products/product_model.dart';
import 'package:moonit/app/theams/app_colors.dart';

class PriceQuantityView extends StatelessWidget {
  final ProductModel product;
  final int productQuantity;
  final Function onProductQuantityDecrease;
  final Function onProductQuantityIncreases;
  
  const PriceQuantityView({
    super.key,
    required this.product,
    required this.productQuantity,
    required this.onProductQuantityDecrease,
    required this.onProductQuantityIncreases
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if(((product.discountPrice ?? 0) > 0))
                Row(
                  children: [
                    Text("-${product.discountPercentage.toStringAsFixed(2)}%  ",
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(color: errorColor, fontWeight: FontWeight.w400)
                    ),
                    Text("₹ ${product.discountPrice?.toStringAsFixed(2) ?? 0}",
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: textPrimaryColor, fontWeight: FontWeight.w400))
                  ],
                ),
              Text("₹ ${product.effectivePrice.toStringAsFixed(2)}",
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: textPrimaryColor,
                    fontWeight: FontWeight.w400,
                    fontSize: ((product.discountPrice ?? 0) > 0) ? 16 : 24,
                    decoration: ((product.discountPrice ?? 0) > 0) ? TextDecoration.lineThrough : TextDecoration.none))
            ],
          ),
          Flexible(
            child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                decoration: BoxDecoration(
                  color: lightGreyColor,
                  border: Border.all(color: greyColor),
                  borderRadius: BorderRadius.circular(30)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        splashColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        icon: Icon(Icons.remove),
                        onPressed: () => onProductQuantityDecrease()
                      ),
                    ),
                    Text(productQuantity.toString(), style: Theme.of(context).textTheme.bodyLarge),
                    Flexible(
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        splashColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        icon: Icon(Icons.add),
                        onPressed: () => onProductQuantityIncreases()
                      )
                    )
                  ])),
          )
        ],
      ),
    );
  }  
}