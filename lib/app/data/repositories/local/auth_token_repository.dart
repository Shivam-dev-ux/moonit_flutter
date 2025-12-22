import 'package:moonit/app/data/provider/local/auth_token_provider.dart';

class AuthTokenRepository {
  Future<AuthTokenProvider> storeFromJson(Map<String, dynamic> headers) async {
    return AuthTokenProvider.storeFromJson(headers);
  }

  bool isUserLoggedIn() {
    return AuthTokenProvider.isUserLoggedIn();
  }

  Future<Map<String, Map<String, String>>> retriveTokenFromStore() async {
    return AuthTokenProvider.retrive();
  }

  void logout({bool redirectToStart = false}) async {
  }
}