import 'package:gestop/app/features/auth/domain/params/forgot_password_param.dart';
import 'package:gestop/app/features/auth/domain/params/reset_password_param.dart';
import 'package:gestop/app/features/auth/domain/params/verify_email_param.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class PasswordResetRepository {
  AsyncResult<Unit> forgotPassword(ForgotPasswordParam param);
  AsyncResult<Unit> verifyOtp(VerifyEmailParam param);
  AsyncResult<Unit> resetPassword(ResetPasswordParam param);
}
