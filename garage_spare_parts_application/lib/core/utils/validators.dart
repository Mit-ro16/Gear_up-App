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

 
  static String? factoryName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Factory name is required";
    }

    if (value.trim().length < 3) {
      return "Factory name must be at least 3 characters";
    }

    final regex = RegExp(r"^[a-zA-Z0-9 ]+$");
    if (!regex.hasMatch(value.trim())) {
      return "Factory name can contain only letters, numbers and spaces";
    }

    return null;
  }

  
  static String? city(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "City is required";
    }

    if (value.trim().length < 2) {
      return "City must be at least 2 characters";
    }

    final regex = RegExp(r"^[a-zA-Z ]+$");
    if (!regex.hasMatch(value.trim())) {
      return "City can contain only alphabets";
    }

    return null;
  }

 
  static String? address(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Address is required";
    }

    if (value.trim().length < 10) {
      return "Address must be at least 10 characters";
    }

    final onlyNumbers = RegExp(r"^[0-9]+$");
    if (onlyNumbers.hasMatch(value.trim())) {
      return "Address cannot be only numbers";
    }

    return null;
  }
}
