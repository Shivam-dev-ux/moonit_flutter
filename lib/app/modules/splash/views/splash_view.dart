import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:moonit/app/modules/splash/controllers/splash_controller.dart';
import 'package:moonit/app/theams/app_colors.dart';
import 'package:moonit/app/utils/image_const/image_constant.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    controller.isLoggedIn.value;
    return Scaffold(
      body: Stack(
        children: <Widget>[
          Center(
            child: SizedBox(
              width: double.infinity,
              height: 80,
              child: Image.asset(SplashImages.SPLASH_LOGO),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: EdgeInsets.only(
                bottom: MediaQuery.of(context).size.height * 0.07,
              ),
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: splashSecureContainer,
                border: Border.all(color: splashSecureBorder),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
