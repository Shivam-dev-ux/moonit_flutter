import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:moonit/app/modules/login/local_widget/number_verification_view.dart';
import 'package:moonit/app/modules/login/local_widget/otp_view.dart';
import 'package:moonit/app/theams/app_colors.dart';
import 'package:moonit/app/utils/image_const/image_constant.dart';

import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Obx(() => SizedBox(
            height: Get.height,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if(controller.numberIsSubmitted.value)
                  InkWell(
                    onTap: controller.onBackClick,
                    child: Container(
                      margin: EdgeInsets.all(4),
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: textDarkColor)
                      ),
                      child: Icon(Icons.arrow_back, size: 24),
                    ),
                  ),
                Expanded(
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Column(
                          children: [
                            SizedBox(height: 20),
                            Container(
                                width: Get.width * 0.7,
                                height: 70,
                                decoration: BoxDecoration(image: DecorationImage(image: AssetImage(LoginImages.APP_ICON)))
                            ),
                          ],
                        ),
                        SizedBox(height: 80),
                        if(!controller.numberIsSubmitted.value)
                          NumberVerification(
                            mobileNumberController: controller.mobileNumberController,
                            onNumberSubmit: controller.onNumberSubmitted,
                            autoValidateMode: controller.autoValidateMode.value,
                            formKey: controller.formKey)
                        else
                          OTPView(),
                      ]),
                ),
              ],
            ),
          )),
        )
      ));
  }
}
