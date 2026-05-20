class AuthValidators {
  static String? emailValidator(String? value) {
    if(value == null || value.isEmpty) {
      return 'Required';
    }

    final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegex.hasMatch(value)) {
      return "Enter valid email address";
    }

    return null;
  }

  static String? passwordValidator(String? value) {
    if(value == null || value.isEmpty) {
      return 'Required';
    }

    if(value.length < 6) {
      return 'Password must be at least 6 characters';
    }

    return null;
  }

  static String? nameValidator(String? value) {
    if(value == null || value.isEmpty) {
      return 'Required';
    }

    return null;
  }

  static String? otpValidator(String? value) {
    if(value == null || value.trim().isEmpty) {
      return 'Required';
    }

    if(value.trim().length != 6) {
      return 'Enter 6 digits!';
    }

    return null;
  }

  static String? confirmPasswordValidator(String? value, String password) {
    if(value == null || value.isEmpty) {
      return 'Required';
    }

    if(value != password) {
      return 'Password doesn\'t match';
    }

    return null;
  }
}