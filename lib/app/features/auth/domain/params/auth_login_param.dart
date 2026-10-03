// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

import 'package:gestop/app/core/value_objects/email_value_object.dart';

class AuthLoginParam extends Equatable {
  final EmailValueObject email;
  final String password;
  final int systemUnitId;
  final String? so;

  const AuthLoginParam({
    required this.email,
    required this.password,
    required this.systemUnitId,
    this.so,
  });

  @override
  List<Object?> get props => [email, password, systemUnitId, so];
}
