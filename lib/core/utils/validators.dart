class Validators {
  static String? validateEmail(String? value) {
    if (value?.isEmpty ?? true) {
      return 'Email is required';
    }
    if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(value!)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value?.isEmpty ?? true) {
      return 'Password is required';
    }
    if ((value?.length ?? 0) < 8) {
      return 'Password must be at least 8 characters';
    }
    if (!RegExp(r'(?=.*[a-z])').hasMatch(value!)) {
      return 'Password must contain lowercase letters';
    }
    if (!RegExp(r'(?=.*[A-Z])').hasMatch(value)) {
      return 'Password must contain uppercase letters';
    }
    if (!RegExp(r'(?=.*\d)').hasMatch(value)) {
      return 'Password must contain numbers';
    }
    return null;
  }

  static String? validateConfirmPassword(String? value, String? password) {
    if (value?.isEmpty ?? true) {
      return 'Please confirm your password';
    }
    if (value != password) {
      return 'Passwords do not match';
    }
    return null;
  }

  static String? validateName(String? value) {
    if (value?.isEmpty ?? true) {
      return 'Name is required';
    }
    if ((value?.length ?? 0) < 2) {
      return 'Name must be at least 2 characters';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (value?.isEmpty ?? true) {
      return 'Phone number is required';
    }
    if (!RegExp(r'^\+?[\d\s\-()]{10,}$').hasMatch(value!)) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  static String? validateRequired(String? value, {String? fieldName}) {
    if (value?.isEmpty ?? true) {
      return '${fieldName ?? 'This field'} is required';
    }
    return null;
  }

  static String? validateMinLength(String? value, int minLength, {String? fieldName}) {
    if (value?.isEmpty ?? true) {
      return '${fieldName ?? 'This field'} is required';
    }
    if ((value?.length ?? 0) < minLength) {
      return '${fieldName ?? 'This field'} must be at least $minLength characters';
    }
    return null;
  }

  static String? validateNumeric(String? value) {
    if (value?.isEmpty ?? true) {
      return 'This field is required';
    }
    if (!RegExp(r'^\d+(\.\d+)?$').hasMatch(value!)) {
      return 'Please enter a valid number';
    }
    return null;
  }
}
