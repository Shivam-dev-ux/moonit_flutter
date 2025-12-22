import 'carts.dart';

class CartModel {
  List<Carts> carts;
  int totalCarts;

  CartModel.fromJson(Map<String, dynamic> json)
    : carts = (json["carts"] != null) ? Carts.listFromJson(json["carts"]) : [],
      totalCarts = json["total_carts"];
}