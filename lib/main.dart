import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:moonit/app/theams/app_theme.dart';
import 'package:toastification/toastification.dart';

import 'app/data/provider/local/auth_token_provider.dart';
import 'app/lang/translation_service.dart';
import 'app/routes/app_pages.dart';
import 'app/utils/dependency_injection.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  DependencyInjection.init();
  await AuthTokenProvider.retrive();
  await Hive.initFlutter();
  runApp(
    ToastificationWrapper(
      config: ToastificationConfig(
        maxTitleLines: 2,
        maxDescriptionLines: 6,
        marginBuilder: (context, alignment) =>
        const EdgeInsets.fromLTRB(0, 16, 0, 110),
      ),
      child: GetMaterialApp(
        title: "Application",
        theme: appThemeData,
        locale: TranslationService.locale,
        fallbackLocale: TranslationService.fallbackLocale,
        translations: TranslationService(),
        initialRoute: AppPages.INITIAL,
        getPages: AppPages.routes,
      ),
    ),
  );
}
