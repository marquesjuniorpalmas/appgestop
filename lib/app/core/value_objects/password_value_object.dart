// ignore_for_file: deprecated_member_use

import 'package:uikit/uikit.dart';

class PasswordValueObject {
  final String value;

  PasswordValueObject._(this.value);
  
  static final RegExp _regex = RegExp(RegexToken.length);

  factory PasswordValueObject(String input) {
    if (!_regex.hasMatch(input)) {
      throw Exception('Código inválido');
    }

    return PasswordValueObject._(input);
  }
}