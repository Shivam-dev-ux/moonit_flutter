import 'package:moonit/app/data/models/products/product_model.dart';

class CartItems {
  String cartItemId;
  double itemTotal;
  double itemTotalWithGst;
  ProductModel? product;
  int quantity;

  CartItems.fromJson(Map<String, dynamic> json)
    : cartItemId = json["cart_item_id"] ?? "",
      itemTotal = double.tryParse(json["item_total"]) ?? 0.0,
      itemTotalWithGst = double.tryParse(json["item_total_with_gst"]) ?? 0.0,
      product = (json["product"] != null) ? ProductModel.fromJson(json["product"]) :  null,
      quantity = json["quantity"] ?? "";

  static List<CartItems> listFromJson(List<dynamic> json) {
    return json.map<CartItems>((json) {
      return CartItems.fromJson(json);
    }).toList();
  }
}