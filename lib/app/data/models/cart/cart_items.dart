import 'package:moonit/app/data/models/products/product_model.dart';

class CartItems {
  String cartItemId;
  double itemTotal;
  double itemTotalWithGst;
  List<ProductModel> product;
  int quantity;

  CartItems.fromJson(Map<String, dynamic> json)
    : cartItemId = json["cartItemId"] ?? "",
      itemTotal = json["itemTotal"] ?? 0.0,
      itemTotalWithGst = json["itemTotalWithGst"] ?? 0.0,
      product = (json["product"] != null) ? ProductModel.listFromJson(json["product"]) : [],
      quantity = json["quantity"] ?? "";

  static List<CartItems> listFromJson(List<dynamic> json) {
    return json.map<CartItems>((json) {
      return CartItems.fromJson(json);
    }).toList();
  }
}