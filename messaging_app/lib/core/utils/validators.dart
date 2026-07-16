class Validators {
  Validators._();

  static final RegExp _e164Phone = RegExp(r'^\+[1-9]\d{7,14}$');
  static final RegExp _username = RegExp(r'^[a-z0-9_]{3,20}$');
  static final RegExp _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Enter your phone number';
    }
    if (!_e164Phone.hasMatch(value.trim())) {
      return 'Enter a valid phone number, e.g. +15551234567';
    }
    return null;
  }

  static String? otp(String? value, {int length = 6}) {
    if (value == null || value.trim().length != length) {
      return 'Enter the $length-digit code';
    }
    if (!RegExp(r'^\d+$').hasMatch(value.trim())) {
      return 'Code must be numeric';
    }
    return null;
  }

  static String? username(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Choose a username';
    }
    if (!_username.hasMatch(value.trim())) {
      return '3-20 characters: lowercase letters, numbers, underscore';
    }
    return null;
  }

  static String? displayName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Enter your name';
    }
    if (value.trim().length > 50) {
      return 'Name is too long';
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Enter your email';
    }
    if (!_email.hasMatch(value.trim())) {
      return 'Enter a valid email address';
    }
    return null;
  }
}
