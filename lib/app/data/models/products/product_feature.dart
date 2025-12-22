class ProductFeature {
  List<String> colors;
  List<String> sizes;

  ProductFeature.fromJson(Map<String, dynamic> json)
    : colors = json["colors"] != null ? List<String>.from(json["colors"]) : [],
      sizes = json["sizes"] != null ? List<String>.from(json["sizes"]) : [];
}