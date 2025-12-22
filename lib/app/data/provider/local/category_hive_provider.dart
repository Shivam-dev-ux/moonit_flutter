import 'dart:convert';

import 'package:hive/hive.dart';

class CategoryHiveProvider {
  static Future<Box> _box() async {
    Box box = await Hive.openBox('userInfo');
    return box;
  }

  static void storeAppDropDownItems(Map<String, dynamic> result) async {
    final Box box = await _box();
    await box.put('dropDownItems', jsonEncode(result));
  }

  static Future<Map<String, dynamic>> fetchAppDropDownItems() async {
    final Box box = await _box();
    final String? result = box.get('dropDownItems');
    if (result != null) {
      return jsonDecode(result) as Map<String, dynamic>;
    }
    return <String, dynamic>{};
  }

}