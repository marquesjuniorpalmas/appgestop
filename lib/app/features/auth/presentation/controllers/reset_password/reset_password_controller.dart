// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/features/auth/domain/params/forgot_password_param.dart';
import 'package:gestop/app/features/auth/domain/params/reset_password_param.dart';
import 'package:gestop/app/features/auth/domain/params/verify_email_param.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/features/auth/presentation/viewmodels/password_reset/password_reset_viewmodel.dart';

part 'reset_password_controller.g.dart';

class ResetPasswordController = ResetPasswordControllerBase
    with _$ResetPasswordController;

abstract class ResetPasswordControllerBase with Store {
  final PasswordResetViewmodel passwordResetViewmodel;
  ResetPasswordControllerBase({required this.passwordResetViewmodel});

  @computed
  String? get code => passwordResetViewmodel.code;

  @computed
  String? get time => passwordResetViewmodel.time;

  @computed
  bool get isLoading => passwordResetViewmodel.isLoading;

  @computed
  bool get isServerError => passwordResetViewmodel.serverError;

  @computed
  bool get canResend => passwordResetViewmodel.canResend;

  Future<void> forgotPassword(ForgotPasswordParam data) async {
    await passwordResetViewmodel.forgotPassword(data);
  }

  Future<void> verifyOtp(VerifyEmailParam data) async {
    await passwordResetViewmodel.verifyOtp(data);
  }

  Future<void> resetPassword(ResetPasswordParam data) async {
    await passwordResetViewmodel.resetPassword(data);
  }

  Future<void> loadTime() async {
    await passwordResetViewmodel.loadTime();
  }
}
