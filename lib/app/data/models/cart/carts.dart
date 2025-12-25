import 'package:moonit/app/data/models/cart/cart_items.dart';
import 'package:moonit/app/data/models/shops/shop.dart';

class Carts {
  String cartId;
  double cartSubTotal;
  double cartTotal;
  bool isActive;
  List<CartItems> items;
  Shop shop;

  Carts.fromJson(Map<String, dynamic> json)
      : cartId = json["cart_id"] ?? "",
        cartSubTotal = double.tryParse(json["cart_subtotal"]) ?? 0.0,
        cartTotal = double.tryParse(json["cart_total"]) ?? 0.0,
        isActive = json["is_active"] ?? false,
        items = (json["items"] != null) ? CartItems.listFromJson(json["items"]) : [],
        shop = Shop.fromJson(json["shop"]);

  static List<Carts> listFromJson(List<dynamic> json) {
    return json.map<Carts>((json) {
      return Carts.fromJson(json);
    }).toList();
  }
}