import 'package:equatable/equatable.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';
import 'package:gestop/app/core/value_objects/password_value_object.dart';
import 'package:gestop/app/core/value_objects/phone_value_object.dart';

class AuthRegisterParam extends Equatable {
  final String name;
  final EmailValueObject email;
  final PasswordValueObject password;
  final PhoneValueObject telemovel;

  const AuthRegisterParam({
    required this.name,
    required this.email,
    required this.password,
    required this.telemovel,
  });

  @override
  List<Object?> get props => [name, email, password, telemovel];
}
