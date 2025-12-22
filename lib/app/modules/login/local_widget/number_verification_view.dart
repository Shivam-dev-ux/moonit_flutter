import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:moonit/app/global_widget/buttons/mi_elevated_button.dart';
import 'package:moonit/app/theams/app_colors.dart';
import 'package:moonit/app/theams/text_box_style.dart';
import 'package:moonit/app/utils/validator.dart';

class NumberVerification extends StatelessWidget {
  final TextEditingController mobileNumberController;
  final Function onNumberSubmit;
  final AutovalidateMode autoValidateMode;
  final formKey;

  const NumberVerification({
    super.key,
    required this.mobileNumberController,
    required this.onNumberSubmit,
    required this.autoValidateMode,
    required this.formKey
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("login/twoStepVerification".tr,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: textDarkColor),
            textAlign: TextAlign.center,
            maxLines: 2),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("login/completeDetailsMessage".tr,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            Text("login/mooonit".tr,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: textPrimaryColor),
            )
          ],
        ),
        SizedBox(height: 20),
        Form(
          key: formKey,
          autovalidateMode: autoValidateMode,
          child: Column(
            children: [
              TextFormField(
                controller: mobileNumberController,
                maxLength: 10,
                validator: Validator.validateMobileNo,
                keyboardType: TextInputType.phone,
                decoration: textBoxStyle(
                  hintText: "textField/login/phone".tr,
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(left: 8, right: 4),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('🇮🇳', style: TextStyle(fontSize: 18)),
                        SizedBox(width: 4),
                        Text('+91', style: TextStyle(fontSize: 14, color: Colors.black)),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              MIElevatedButton(
                  minHeight: 50,
                  onPressed: () => onNumberSubmit(),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("button/login/sendOneTimePassword".tr,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: textPrimaryColor
                          )
                      ),
                      Icon(Icons.arrow_forward_rounded, color: textPrimaryColor)
                    ],
                  )
              ),
            ],
          ))
      ],
    );
  }
}