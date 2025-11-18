import 'package:garage_spare_parts_application/core/constants/string_constants.dart';

class AppValidators {
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return StringConstants.emailRequired;
    }

    const pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
    final regex = RegExp(pattern);

    if (!regex.hasMatch(value)) {
      return StringConstants.validEmail;
    }

    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return StringConstants.passwordRequired;
    }

    if (value.length < 6) {
      return StringConstants.passwordMinLength;
    }

    return null;
  }

  
}
