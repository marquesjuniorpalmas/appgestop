// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'password_reset_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PasswordResetViewmodel on PasswordResetViewmodelBase, Store {
  late final _$isLoadingAtom = Atom(
    name: 'PasswordResetViewmodelBase.isLoading',
    context: context,
  );

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$serverErrorAtom = Atom(
    name: 'PasswordResetViewmodelBase.serverError',
    context: context,
  );

  @override
  bool get serverError {
    _$serverErrorAtom.reportRead();
    return super.serverError;
  }

  @override
  set serverError(bool value) {
    _$serverErrorAtom.reportWrite(value, super.serverError, () {
      super.serverError = value;
    });
  }

  late final _$codeAtom = Atom(
    name: 'PasswordResetViewmodelBase.code',
    context: context,
  );

  @override
  String? get code {
    _$codeAtom.reportRead();
    return super.code;
  }

  @override
  set code(String? value) {
    _$codeAtom.reportWrite(value, super.code, () {
      super.code = value;
    });
  }

  late final _$timeAtom = Atom(
    name: 'PasswordResetViewmodelBase.time',
    context: context,
  );

  @override
  String? get time {
    _$timeAtom.reportRead();
    return super.time;
  }

  @override
  set time(String? value) {
    _$timeAtom.reportWrite(value, super.time, () {
      super.time = value;
    });
  }

  late final _$canResendAtom = Atom(
    name: 'PasswordResetViewmodelBase.canResend',
    context: context,
  );

  @override
  bool get canResend {
    _$canResendAtom.reportRead();
    return super.canResend;
  }

  @override
  set canResend(bool value) {
    _$canResendAtom.reportWrite(value, super.canResend, () {
      super.canResend = value;
    });
  }

  late final _$forgotPasswordAsyncAction = AsyncAction(
    'PasswordResetViewmodelBase.forgotPassword',
    context: context,
  );

  @override
  Future<void> forgotPassword(ForgotPasswordParam data) {
    return _$forgotPasswordAsyncAction.run(() => super.forgotPassword(data));
  }

  late final _$verifyOtpAsyncAction = AsyncAction(
    'PasswordResetViewmodelBase.verifyOtp',
    context: context,
  );

  @override
  Future<void> verifyOtp(VerifyEmailParam data) {
    return _$verifyOtpAsyncAction.run(() => super.verifyOtp(data));
  }

  late final _$resetPasswordAsyncAction = AsyncAction(
    'PasswordResetViewmodelBase.resetPassword',
    context: context,
  );

  @override
  Future<void> resetPassword(ResetPasswordParam data) {
    return _$resetPasswordAsyncAction.run(() => super.resetPassword(data));
  }

  late final _$loadTimeAsyncAction = AsyncAction(
    'PasswordResetViewmodelBase.loadTime',
    context: context,
  );

  @override
  Future<void> loadTime() {
    return _$loadTimeAsyncAction.run(() => super.loadTime());
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
serverError: ${serverError},
code: ${code},
time: ${time},
canResend: ${canResend}
    ''';
  }
}
