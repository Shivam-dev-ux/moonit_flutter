import 'package:moonit/app/data/models/user/user_model.dart';

class UserPermissionsSingleton {
  UserPermissionsSingleton._internal();

  static final UserPermissionsSingleton _instance =
  UserPermissionsSingleton._internal();

  static UserPermissionsSingleton get instance => _instance;

  final Map<String, dynamic> permissions = {};

  bool hasAccessAll = false;
  bool hasInitialLoad = false;
  User? user;

  void initialize(
      Map<String, dynamic>? permission,
      bool accessAll, {
        bool enableCamelCase = false,
        required User user,
      }) async {
    // Get.updateLocale(Locale(user.languagePreference));
    permissions.updateAll((key, value) => false);
    hasInitialLoad = true;
    this.user = user;
    hasAccessAll = accessAll;
    // if (!user.isPermissionPaused && permission != null) {
    //   permission.forEach((key, value) {
    //     if (key == "__typename") return;
    //     if (key == "id") return;
    //     if (key == "userId") return;
    //     if (key == "user_id") return;
    //     String localKey = enableCamelCase ? toCamelCase(key) : key;
    //     this.permissions[localKey] = value;
    //   });
    // }
  }

  static String toCamelCase(String str) {
    String s = str
        .replaceAllMapped(
        RegExp(
            r'[A-Z]{2,}(?=[A-Z][a-z]+[0-9]*|\b)|[A-Z]?[a-z]+[0-9]*|[A-Z]|[0-9]+'),
            (Match m) =>
        "${m[0]?[0].toUpperCase()}${m[0]?.substring(1).toLowerCase()}")
        .replaceAll(RegExp(r'(_|-|\s)+'), '');
    return s[0].toLowerCase() + s.substring(1);
  }

  bool isUserHasPermission(String key) {
    if (!hasInitialLoad) return false;
    if (hasAccessAll && key == 'hideProductRateFromDelivery') return false;
    if (hasAccessAll) return true;
    // if (key.contains('employee') && this.user!.isDistributor) return false;
    return permissions[key] ?? false;
  }

  bool checkPermission(String key) {
    var value = isUserHasPermission(key);
    if (!value) showError();
    return value;
  }

  bool sameUser(User u) => u.id == (user?.id ?? "");

  void showError() {}
}