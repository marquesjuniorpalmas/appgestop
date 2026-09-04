// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

import 'package:gestop/app/core/value_objects/code_value_object.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';
import 'package:gestop/app/core/value_objects/password_value_object.dart';

class ResetPasswordParam extends Equatable {
  final EmailValueObject email;
  final CodeValueObject code;
  final PasswordValueObject password;
  final PasswordValueObject passwordConfirmation;
  final int systemUnitId;
  const ResetPasswordParam({
    required this.email,
    required this.code,
    required this.password,
    required this.passwordConfirmation,
    required this.systemUnitId,
  });

  @override
  List<Object?> get props => [email, code, password, passwordConfirmation, systemUnitId];
}
