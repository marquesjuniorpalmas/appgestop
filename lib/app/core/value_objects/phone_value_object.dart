// ignore_for_file: deprecated_member_use

import 'package:uikit/uikit.dart';

class PhoneValueObject {
  final String value;

  PhoneValueObject._(this.value);
  
  static final RegExp _regex = RegExp(RegexToken.phone);

  factory PhoneValueObject(String input) {
    if (!_regex.hasMatch(input)) {
      throw Exception('Telefone inválido');
    }

    return PhoneValueObject._(input);
  }
}