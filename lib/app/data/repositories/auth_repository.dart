import 'package:dio/dio.dart';
import 'package:moonit/app/data/provider/remote/auth_api.dart';

class AuthRepository {
  final AuthApi authApi;

  AuthRepository({required this.authApi});

  Future<Response?> login(String phoneNumber) async {
    final response = await authApi.login(phoneNumber);
    return response;
  }

  Future<Response?> verifyOtp(String otp, String phoneNumber) async {
    final response = await authApi.otpVerify(otp, phoneNumber);
    return response;
  }

  Future<Response?> sendOtp() async {
    final response = await authApi.resendOtp();
    return response;
  }
}