import 'package:flutter/material.dart';
import 'package:moonit/app/global_widget/buttons/mi_elevated_button.dart';
import 'package:moonit/app/theams/app_colors.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({super.key});

  Widget priceRow(String key, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(key),
        Text(value, style: TextStyle(fontSize: 18),),
      ],
    );
  }

  OutlineInputBorder get border => OutlineInputBorder(
  borderRadius: BorderRadius.circular(30),
  borderSide: BorderSide(color: dividerColor, width: 1),
  );

  Widget promoCodeField() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
                hintText: "Add promo code",
                hintStyle: TextStyle(color: dividerColor),
                isDense: true,
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                fillColor: mediumGreyContainerBackground,
                filled: true,
                enabledBorder: border,
                border: border,
                focusedBorder: border,
                prefixIcon: Icon(Icons.local_offer_outlined, size: 23, color: dividerColor,)
            ),
          ),
        ),
        SizedBox(width: 20,),
        MIElevatedButton(
            onPressed: (){},
            minHeight: 46,
            minWidth: 100,
            color: yellowPaletteColor.withValues(alpha: 0.6),
            borderSide: BorderSide(color: yellowPaletteColor),
            child: Text("Apply")
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: mediumGreyContainerBackground)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Order Summary", style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w300
          ),),
          SizedBox(height: 20,),
          priceRow("Subtotal", "Rs. 999.00"),
          SizedBox(height: 8,),
          priceRow("Discount (-20%)", "Rs. 99.00"),
          SizedBox(height: 8,),
          priceRow("Delivery Fee", "Rs. 120.00"),
          SizedBox(height: 8,),
          Divider(height: 1,),
          SizedBox(height: 8,),
          priceRow("Total", "Rs. 999.00"),
          SizedBox(height: 20,),
          promoCodeField(),
          SizedBox(height: 16,),
          MIElevatedButton(
            onPressed: (){},
            minWidth: double.infinity,
            minHeight: 45,
            child: Text("Proceed To Checkout", style: TextStyle(color: errorColor),)
          )
        ],
      ),
    );
  }
}
