import 'package:equatable/equatable.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';

class AuthLoginParam extends Equatable {
  final EmailValueObject email;
  final String senha;

  const AuthLoginParam({required this.email, required this.senha});

  @override
  List<Object?> get props => [email, senha];
}
