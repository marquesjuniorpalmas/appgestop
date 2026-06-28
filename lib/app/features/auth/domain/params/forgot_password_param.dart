// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';

class ForgotPasswordParam extends Equatable {
  final EmailValueObject email;
  const ForgotPasswordParam({required this.email});

  @override
  List<Object?> get props => [email];
}
