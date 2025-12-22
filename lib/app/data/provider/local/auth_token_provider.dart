import 'package:shared_preferences/shared_preferences.dart';

class AuthTokenProvider {
  String? accessToken;
  String? refreshToken;
  String? expiry;
  String? uid;

  static final AuthTokenProvider _singleton = AuthTokenProvider._internal();

  factory AuthTokenProvider() {
    return _singleton;
  }

  AuthTokenProvider._internal();

  static Map<String, String> toJson() {
    return {
      "access_token": _singleton.accessToken ?? "",
      "refresh_token": _singleton.refreshToken ?? "",
      "expires_in": _singleton.expiry ?? "",
      "uid": _singleton.uid ?? "",
    };
  }

  static Future<AuthTokenProvider> storeFromJson(json) async {
    _fromJson(json);
    await _store();
    return _singleton;
  }

  static void clear() async {
    final SharedPreferences prefs = await _prefs();
    prefs.clear();
    _singleton.accessToken = "";
    _singleton.refreshToken = "";
    _singleton.expiry = "";
    _singleton.uid = "";
  }

  static Future<Map<String, Map<String, String>>> retrive() async {
    final SharedPreferences prefs = await _prefs();
    var token = {
      "tokens": {
        "access_token": prefs.getString('accessToken') ?? "",
        "refresh_token": prefs.getString('refreshToken') ?? "",
        "expires_in": prefs.getString('expiry') ?? "",
      },
      "user": {
        "user_id": prefs.getString('uid') ?? "",
      }
    };

    _fromJson(token);
    return token;
  }

  static Future<SharedPreferences> _prefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs;
  }

  static _store() async {
    final SharedPreferences prefs = await _prefs();

    prefs.setString("accessToken", _singleton.accessToken ?? "");
    prefs.setString("refreshToken", _singleton.refreshToken ?? "");
    prefs.setString("expiry", _singleton.expiry ?? "");
    prefs.setString("uid", _singleton.uid ?? "");
  }

  static void _fromJson(json) {
    _singleton.accessToken = json["tokens"]['access_token'] ?? _singleton.accessToken;
    _singleton.refreshToken = json["tokens"]["refresh_token"] ?? _singleton.refreshToken;
    _singleton.expiry = json["tokens"]['expires_in'].toString() ?? _singleton.expiry;
    _singleton.uid = json["user"]['user_id'] ?? _singleton.uid;
  }

  static bool isUserLoggedIn() {
    return isTokenValid(AuthTokenProvider.toJson());
  }

  static bool isTokenValid(token) {
    return _isTokenPresent(token) && _isTokenNotExpired(token);
  }

  static bool _isTokenNotExpired(token) {
    DateTime now = DateTime.now();
    return !now.isAfter(_expiryDate(token));
  }

  static DateTime _expiryDate(token) {
    if (token['expires_in']==null || token['expires_in']=="") return DateTime(1970);
    return DateTime.now().add(Duration(seconds: int.parse(token['expires_in'])));
  }

  static bool _isTokenPresent(token) {
    final List<String> tokenKeys = ["access_token", "refresh_token", "expires_in", "uid"];
    return tokenKeys
        .every((key) => token.containsKey(key) && token[key] != null);
  }

  static int tokenExpireInSeconds() {
    return _expiryDate(toJson()).difference(DateTime.now()).inSeconds;
  }
}
