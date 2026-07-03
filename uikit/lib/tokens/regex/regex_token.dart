final class RegexToken {
  static const String hasUppercase = r'(?=.*[A-Z])';

  static const String hasLowercase = r'(?=.*[a-z])';

  static const String hasNumber = r'(?=.*\d)';

  static const String hasSpecialCharacter = r'(?=.*[^a-zA-Z0-9])';

  static const String length = r'^\S{6,}$';

  static const String email = r'^[^\s@]+@[^\s@]+\.[^\s@]+$';

  static const String phone = r'^\+[1-9]\d{8,14}$';
}
