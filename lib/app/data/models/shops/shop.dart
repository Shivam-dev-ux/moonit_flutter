class Shop {
  String shopName;
  String shopLogo;
  String shopId;
  int followers;

  Shop.fromJson(Map<String, dynamic> json)
    : shopName = json["shop_name"] ?? "",
      shopLogo = json["shop_logo"] ?? "",
      shopId = json["shop_id"] ?? "",
      followers = json["followers"] ?? 0;


  static List<Shop> listFromJson(json) {
    return json.map<Shop>((json) {
      return Shop.fromJson(json);
    }).toList();
  }
}