// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

import 'package:gestop/app/core/value_objects/email_value_object.dart';

class ForgotPasswordParam extends Equatable {
  final EmailValueObject email;
  final int systemUnitId;
  const ForgotPasswordParam({
    required this.email,
    required this.systemUnitId,
  });

  @override
  List<Object?> get props => [email, systemUnitId];
}
