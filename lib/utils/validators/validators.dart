import 'package:intl/intl.dart';

class UValidator {
  UValidator._();

  static String? validateEmptyText(String? fieldName, String? value) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? validatePinCode(String? pinCode) {
    if (pinCode == null || pinCode.isEmpty) {
      return 'PinCode is required';
    }
    if (pinCode.length < 6) {
      return 'PinCode must be 6 Digits';
    }
    return null;
  }

  static String? validateAge(String? input) {
    if (input == null || input.isEmpty) {
      return 'Date of Birth is required.';
    }

    try {
      final DateFormat format = DateFormat('dd-MMM-yyyy');
      final DateTime dob = format.parse(input);
      final DateTime today = DateTime.now();
      final int age = today.year -
          dob.year -
          ((today.month < dob.month ||
                  (today.month == dob.month && today.day < dob.day))
              ? 1
              : 0);

      if (age < 18) {
        return 'You must be at least 18 years old.';
      }
    } catch (e) {
      return 'Invalid date format. Use dd-MMM-yyyy.';
    }
    return null;
  }

  static String? validateUserName(String? username) {
    if (username == null || username.isEmpty) {
      return 'Username is required.';
    }

    const pattern = r"^[a-zA-Z0-9_-]{3,20}$";
    final regex = RegExp(pattern);

    bool isValid = regex.hasMatch(username);

    if (isValid) {
      isValid = !username.startsWith('_') &&
          !username.startsWith('-') &&
          !username.endsWith('_') &&
          !username.endsWith('-');
    }

    if (!isValid) {
      return 'Username is not valid';
    }

    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required.';
    }

    final emailRegExp = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegExp.hasMatch(value)) {
      return 'Invalid Email address.';
    }
    return null;
  }

  static String? validatePassword(String? pwd) {
    if (pwd == null || pwd.isEmpty) {
      return 'Password is required.';
    }

    if (pwd.length < 6) {
      return 'Password must be at least 6 characters long';
    }

    return null;
  }

  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required.';
    }

    return validatePhoneNumberFormat(value);
  }

  static String? validatePhoneNumberFormat(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    final phoneRegExp = RegExp(r'^\d{10}$');
    if (!phoneRegExp.hasMatch(value)) {
      return 'Invalid Phone number format (10 digits Required).';
    }
    return null;
  }
}
