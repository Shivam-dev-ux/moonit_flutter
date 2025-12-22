class Constant {
  static String get REST_BASE_URL {
    return "https://api-dev.mooonit.com/api/user";
  }

  static String get CATALOG_API {
    return "$REST_BASE_URL/catalog";
  }

  static String get PRODUCT_API {
    return "$REST_BASE_URL/products/";
  }
}