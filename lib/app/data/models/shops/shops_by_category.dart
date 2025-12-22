import 'package:moonit/app/data/models/shops/shop.dart';

class ShopsByCategory {
  String categoryId;
  int shopsCount;
  List<Shop> shops;

  ShopsByCategory.fromJson(Map<String, dynamic> json)
      : categoryId = json["categoryId"] ?? "",
        shopsCount = json["shop_count"] ?? 0,
        shops = (json["shops"] != null && json["shops"].isNotEmpty) ? Shop.listFromJson(json["shops"]) : [];
}