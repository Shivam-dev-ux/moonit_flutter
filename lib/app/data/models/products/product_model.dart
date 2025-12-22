import 'package:moonit/app/data/models/products/price_breakdown.dart';
import 'package:moonit/app/data/models/products/product_feature.dart';

class ProductModel {
  String name;
  double price;
  String description;
  double? discountPrice;
  bool returnable;
  String status;
  bool taxable;
  String categoryId;
  double discountPercentage;
  double effectivePrice;
  bool hasVariants;
  List media;
  bool isVirtual;
  PriceBreakdown? priceBreakdown;
  String productId;
  double rating;
  double sellerPrice;
  String shopId;
  String shopName;
  int stockQuantity;
  int totalReviews;
  ProductFeature? features;
  List<ProductModel>? variants;

  ProductModel.fromJson(Map<String, dynamic> json)
    : name = json["name"] ?? "",
      price = double.tryParse(json["price"].toString()) ?? 0.0,
      description = json["description"] ?? "",
      discountPrice = double.tryParse(json["discount_price"].toString()) ?? 0.0,
      returnable = json["returnable"] ?? false,
      status = json["status"] ?? "",
      taxable = json["taxable"] ?? false,
      categoryId = json["category_id"] ?? "",
      discountPercentage = double.tryParse(json["discount_percentage"].toString()) ?? 0.0,
      effectivePrice = double.tryParse(json["effective_price"].toString()) ?? 0.0,
      hasVariants = json["has_variants"] ?? false,
      media = json["media"] ?? [],
      isVirtual = json["is_virtual"] ?? false,
      priceBreakdown = (json.containsKey("price_breakdown"))
          ? PriceBreakdown.fromJson(json["price_breakdown"]) : null,
      productId = json["product_id"] ?? "",
      rating = double.tryParse(json["rating"].toString()) ?? 0.0,
      sellerPrice = double.tryParse(json["seller_price"].toString()) ?? 0.0,
      shopId = json["shop_id"] ?? "",
      shopName = json["shop_name"] ?? "",
      stockQuantity = json["stock_quantity"] ?? 0,
      totalReviews = json["total_reviews"] ?? 0,
      features = (json.containsKey("features") && json["features"] != null)
          ? ProductFeature.fromJson(json["features"]) : null,
      variants = (json.containsKey("variants") && json["variants"] != null)
          ? ProductModel.listFromJson(json["variants"]) : null;

  static List<ProductModel> listFromJson(List<dynamic> json) {
    return json.map<ProductModel>((json) {
      return ProductModel.fromJson(json);
    }).toList();
  }

  ProductModel updateFromJson(Map<String, dynamic> json) {
    name = json["name"] ?? name;
    price = json["price"] != null
        ? double.tryParse(json["price"].toString()) ?? price
        : price;
    description = json["description"] ?? description;
    discountPrice = json["discount_price"] ?? discountPrice;
    returnable = json["returnable"] ?? returnable;
    status = json["status"] ?? status;
    taxable = json["taxable"] ?? taxable;
    categoryId = json["category_id"] ?? categoryId;
    effectivePrice = json["effective_price"] ?? effectivePrice;
    hasVariants = json["has_variants"] ?? hasVariants;
    media = json["media"] ?? media;
    isVirtual = json["is_virtual"] ?? isVirtual;
    priceBreakdown = json.containsKey("price_breakdown") && json["price_breakdown"] != null
        ? PriceBreakdown.fromJson(json["price_breakdown"])
        : priceBreakdown;
    rating = json["rating"] ?? rating;
    sellerPrice = json["seller_price"] ?? sellerPrice;
    shopId = json["shop_id"] ?? shopId;
    shopName = json["shop_name"] ?? shopName;
    stockQuantity = json["stock_quantity"] ?? stockQuantity;
    totalReviews = json["total_reviews"] ?? totalReviews;
    features = json.containsKey("features") && json["features"] != null
        ? ProductFeature.fromJson(json["features"])
        : features;
    variants = json.containsKey("variants") && json["variants"] != null
        ? ProductModel.listFromJson(json["variants"])
        : variants;
    return this;
  }
}