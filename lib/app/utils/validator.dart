import 'package:get/get_utils/get_utils.dart';

class Validator {
  static String? validateMobileNo(String? mobileNo) {
    if (mobileNo == null) return null;
    if (GetUtils.isLengthLessThan(mobileNo, 10) ||
        !GetUtils.isNumericOnly(mobileNo)) {
      return "Please enter 10 digit mobile number";
    }
    return null;
  }
}
