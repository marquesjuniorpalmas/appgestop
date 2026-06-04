import 'package:equatable/equatable.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';

class UserLoginParam extends Equatable {
  final EmailValueObject email;
  final String password;

  const UserLoginParam({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}
