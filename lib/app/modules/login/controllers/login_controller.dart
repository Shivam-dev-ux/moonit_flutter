import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:moonit/app/data/repositories/auth_repository.dart';
import 'package:moonit/app/data/repositories/local/auth_token_repository.dart';
import 'package:moonit/app/global_widget/tostification/toastification.dart';
import 'package:moonit/app/routes/app_pages.dart';
import 'package:toastification/toastification.dart';

class LoginController extends GetxController {
  final AuthRepository authRepository;
  final AuthTokenRepository authTokeRepository;

  LoginController({required this.authRepository, required this.authTokeRepository});

  late final TextEditingController mobileNumberController;
  late final TextEditingController otpNumberController;
  final numberIsSubmitted = false.obs;
  final autoValidateMode = AutovalidateMode.disabled.obs;
  final formKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
    mobileNumberController = TextEditingController();
    otpNumberController = TextEditingController();
  }

  void onBackClick() => numberIsSubmitted.value = false;

  Future<void> onNumberSubmitted() async {
    FocusScope.of(Get.context!).unfocus();
    autoValidateMode.value = AutovalidateMode.always;
    if(formKey.currentState!.validate()) {
      try {
        final result = await authRepository.login(mobileNumberController.text);
        if(result != null && result.statusCode == 200) {
          numberIsSubmitted.value = true;
        } else {
          Tostification.tostification(Get.context!,
              descriptionText: result?.statusMessage ?? "",
              toastificationType: ToastificationType.error
          );
        }
      } catch (error) {
        Tostification.tostification(Get.context!,
            descriptionText: error.toString(),
            toastificationType: ToastificationType.error
        );
      }
    }
  }

  Future<void> onOTPSubmitted() async {
    FocusScope.of(Get.context!).unfocus();
    if(otpNumberController.text.length == 6) {
      try {
        final result = await authRepository.verifyOtp(otpNumberController.text, mobileNumberController.text);
        if(result != null && result.statusCode == 200) {
          authTokeRepository.storeFromJson(result.data["data"]);
          Get.offAllNamed(Routes.HOME);
        } else {
          Tostification.tostification(Get.context!,
              descriptionText: result?.statusMessage ?? "",
              toastificationType: ToastificationType.error
          );
        }
      } on DioException catch (error) {
        Tostification.tostification(Get.context!,
            descriptionText: error.response?.data["error"].toString() ?? "",
            toastificationType: ToastificationType.error
        );
      } catch (error) {
        Tostification.tostification(Get.context!,
            descriptionText: error.toString(),
            toastificationType: ToastificationType.error
        );
      }
    } else {
      Tostification.tostification(Get.context!,
          descriptionText: "login/otpVerification/error".tr,
          toastificationType: ToastificationType.error
      );
    }
  }

  void resendOtp() {
    try {

    } catch (error) {
      Tostification.tostification(Get.context!,
          descriptionText: error.toString(),
          toastificationType: ToastificationType.error
      );
    }
  }
}
