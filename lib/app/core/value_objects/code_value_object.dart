// ignore_for_file: deprecated_member_use

import 'package:uikit/uikit.dart';

class CodeValueObject {
  final String value;

  CodeValueObject._(this.value);
  
  static final RegExp _regex = RegExp(RegexToken.length);

  factory CodeValueObject(String input) {
    if (!_regex.hasMatch(input)) {
      throw Exception('Código inválido');
    }

    return CodeValueObject._(input);
  }
}