import 'package:moonit/app/utils/constant.dart';
import 'package:dio/dio.dart';

class AuthApi {
  final Dio _dio = Dio();

  Future<Response?> login(String phoneNumber) async {
    final result = await _dio.post("${Constant.REST_BASE_URL}/auth/send-otp",
        data: {
          "phone_number": phoneNumber
        },
        options: Options(headers: {
          "Content-Type": "application/json",
        })
    );
    return result;
  }

  Future<Response?> otpVerify(String otp, String phoneNumber) async {
    final result = await _dio.post("${Constant.REST_BASE_URL}/auth/verify-otp",
        data: {
          "otp_code": otp,
          "phone_number": phoneNumber
        },
        options: Options(headers: {
          "Content-Type": "application/json",
        })
    );
    return result;
  }

  Future<Response?> resendOtp() async {
    final result = await _dio.post("${Constant.REST_BASE_URL}/auth/verify-otp",
        options: Options(headers: {
          "Content-Type": "application/json",
        })
    );
    return result;
  }
}