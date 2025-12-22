import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:moonit/app/global_widget/buttons/mi_elevated_button.dart';
import 'package:moonit/app/modules/login/controllers/login_controller.dart';
import 'package:moonit/app/theams/app_colors.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';

class OTPView extends GetView<LoginController> {
  const OTPView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("login/otpVerification".tr,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: textDarkColor),
            textAlign: TextAlign.center,
            maxLines: 2),
        Text("login/enterOtpVerificationMessage".tr,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        SizedBox(height: 10),
        Text("******${controller.mobileNumberController.text.substring(6)}"),
        SizedBox(height: 20),
        OtpTextField(
          numberOfFields: 6,
          fieldWidth: Get.width * 0.12,
          fieldHeight: 50,
          borderColor: yellowPaletteColor,
          fillColor: secondaryColor,
          showFieldAsBox: true,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderSide: BorderSide(color: yellowPaletteColor))
          ),
          filled: true,
          focusedBorderColor: yellowPaletteColor,
          onCodeChanged: (String code) {},
          onSubmit: (String verificationCode) => controller.otpNumberController.text = verificationCode,
        ),
        SizedBox(height: 20),
        MIElevatedButton(
          minHeight: 50,
          onPressed: controller.onOTPSubmitted,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("button/login/verify".tr,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: textPrimaryColor
                )
              ),
              Icon(Icons.arrow_forward_rounded, color: textPrimaryColor)
            ],
          )
        ),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("login/notGetCodeMessage".tr,
              style: Theme.of(context).textTheme.bodyMedium
            ),
            InkWell(
              onTap: () {},
              child: Text("login/resend".tr,
                  style: Theme.of(context).textTheme.bodyLarge)
            )
          ],
        )
      ],
    );
  }
}