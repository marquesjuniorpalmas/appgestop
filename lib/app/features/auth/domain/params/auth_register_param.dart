// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

import 'package:gestop/app/core/value_objects/email_value_object.dart';
import 'package:gestop/app/core/value_objects/password_value_object.dart';
import 'package:gestop/app/core/value_objects/phone_value_object.dart';

class AuthRegisterParam extends Equatable {
  final String name;
  final String surname;
  final EmailValueObject email;
  final PasswordValueObject password;
  final PhoneValueObject telemovel;
  final int systemUnitId;

  const AuthRegisterParam({
    required this.name,
    required this.surname,
    required this.email,
    required this.password,
    required this.telemovel,
    required this.systemUnitId,
  });

  @override
  List<Object?> get props => [name, surname, email, password, telemovel, systemUnitId];
}
