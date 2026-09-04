// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

import 'package:gestop/app/core/value_objects/code_value_object.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';

class VerifyEmailParam extends Equatable {
  final EmailValueObject email;
  final CodeValueObject code;
  final int systemUnitId;
  const VerifyEmailParam({
    required this.email,
    required this.code,
    required this.systemUnitId,
  });

  @override
  List<Object?> get props => [email, code, systemUnitId];
}
