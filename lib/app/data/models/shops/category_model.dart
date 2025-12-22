class CategoryModel {
  String id;
  String name;
  String description;
  String image;
  List<CategoryModel> subcategories;

  CategoryModel.fromJson(Map<String, dynamic> json)
    : id = json["categoryId"] ?? "",
      name = json["categoryName"] ?? "",
      description = json["description"] ?? "",
      image = json["imageUrl"] ?? "",
      subcategories = (json["subcategories"] != null && json["subcategories"].length != 0) ? listFromJson(json) : [];

  static List<CategoryModel> listFromJson(json) {
    return json['subcategories'].map<CategoryModel>((json) {
      return CategoryModel.fromJson(json);
    }).toList();
  }
}