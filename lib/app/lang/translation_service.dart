import 'package:flutter/material.dart';
import 'package:get/get.dart';

import "./en.dart";

class TranslationService extends Translations {
  static final locale = Locale('en', 'US');
  static final fallbackLocale = Locale('en', 'US');
  @override
  Map<String, Map<String, String>> get keys => {
        "en": en,
      };
}
