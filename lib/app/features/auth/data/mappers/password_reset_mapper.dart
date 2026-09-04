import 'package:gestop/app/features/auth/domain/params/forgot_password_param.dart';
import 'package:gestop/app/features/auth/domain/params/reset_password_param.dart';
import 'package:gestop/app/features/auth/domain/params/verify_email_param.dart';

extension ForgotPasswordParamMapper on ForgotPasswordParam {
  Map<String, dynamic> toMap() => {
    'email': email.value,
    'system_unit_id': systemUnitId,
  };
}

extension VerifyEmailParamMapper on VerifyEmailParam {
  Map<String, dynamic> toMap() => {
    'email': email.value,
    'code': code.value,
    'system_unit_id': systemUnitId,
  };
}

extension ResetPasswordParamMapper on ResetPasswordParam {
  Map<String, dynamic> toMap() => {
    'email': email.value,
    'code': code.value,
    'password': password.value,
    'password_confirmation': passwordConfirmation.value,
    'system_unit_id': systemUnitId,
  };
}
