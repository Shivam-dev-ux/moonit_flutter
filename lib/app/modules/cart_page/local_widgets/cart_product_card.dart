import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:moonit/app/data/models/cart/cart_items.dart';
import 'package:moonit/app/data/models/cart/carts.dart';
import 'package:moonit/app/data/models/shops/shop.dart';
import 'package:moonit/app/theams/app_colors.dart';

class CartProductCard extends StatelessWidget {
  final List<Carts> carts;
  final Function(String) removeItemFromCart;
  final Function(String, int, int, int, int) updateCartItemQuantity;

  const CartProductCard({
    super.key,
    required this.carts,
    required this.removeItemFromCart,
    required this.updateCartItemQuantity,
  });

  Widget card(String cartId, CartItems cartItem, Shop shop, bool showDivider, int cartIndex, int itemIndex) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: mediumGreyContainerBackground,
                  image: DecorationImage(
                    fit: BoxFit.scaleDown,
                    image: NetworkImage(shop.shopLogo)
                  )
                ),
              ),
              SizedBox(width: 12,),
              Expanded(
                child: SizedBox(
                  height: 100,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(shop.shopName, style: TextStyle(color: subTitleTextColor),),
                            Text(cartItem.product!.name, style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: "Size:",
                                    style: TextStyle(color: textDarkColor)
                                  ),
                                  TextSpan(
                                    text: " Large",
                                    style: TextStyle(color: subTitleTextColor)
                                  )
                                ]
                              )
                            ),
                            Spacer(),
                            Text("Rs. ${cartItem.itemTotal}", style: TextStyle(
                                color: errorLightColor,
                                fontSize: 17
                            ),)
                          ],
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          InkWell(
                            onTap: () => removeItemFromCart(cartId),
                            child: Icon(Icons.delete_forever, color: deleteSliderColor,)
                          ),
                          Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(
                                    color: dividerColor
                                )
                            ),
                            child: Row(
                              children: [
                                IconButton(
                                  onPressed: () => updateCartItemQuantity(
                                    cartItem.cartItemId,
                                    cartItem.quantity - 1,
                                    (cartItem.product?.stockQuantity ?? 0),
                                    cartIndex,
                                    itemIndex
                                  ),
                                  icon: Icon(Icons.remove, size: 20,),
                                  visualDensity: VisualDensity.compact,
                                ),
                                SizedBox(width: 2,),
                                Text(cartItem.quantity.toString(), style: TextStyle(fontSize: 15),),
                                SizedBox(width: 2,),
                                IconButton(
                                  onPressed: () => updateCartItemQuantity(
                                    cartItem.cartItemId,
                                    cartItem.quantity + 1,
                                    (cartItem.product?.stockQuantity ?? 0),
                                    cartIndex,
                                    itemIndex
                                  ),
                                  icon: Icon(Icons.add,  size: 20),
                                  visualDensity: VisualDensity.compact,
                                ),
                              ],
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
          if(showDivider) Divider(height: 1).paddingOnly(top: 12)
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: mediumGreyContainerBackground)
      ),
      child: Column(
        children: List.generate(
          carts.length,
          (index) {
            return Column(
              children: List.generate(
                carts[index].items.length,
                (i) => card(
                  carts[index].cartId,
                  carts[index].items[i],
                  carts[index].shop,
                  (index != (carts.length-1)),
                  index,
                  i
                )
              ),
            );
          }
        ),
      ),
    );
  }
}
