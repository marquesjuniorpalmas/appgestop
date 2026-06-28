// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';

import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/utils/constants/local/local_storage_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/auth/domain/params/forgot_password_param.dart';
import 'package:gestop/app/features/auth/domain/params/reset_password_param.dart';
import 'package:gestop/app/features/auth/domain/params/verify_email_param.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/core/services/local/local_storage_service.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/features/auth/domain/repositories/password_reset_repository.dart';

part 'password_reset_viewmodel.g.dart';

class PasswordResetViewmodel = PasswordResetViewmodelBase
    with _$PasswordResetViewmodel;

abstract class PasswordResetViewmodelBase with Store {
  final PasswordResetRepository passwordResetRepository;
  final LocalStorageService localStorageService;
  final ResultMessageService resultMessageService;
  PasswordResetViewmodelBase({
    required this.passwordResetRepository,
    required this.localStorageService,
    required this.resultMessageService,
  });

  @observable
  bool isLoading = false;

  @observable
  bool serverError = false;

  @observable
  String? code;

  @observable
  String? time = "00:00";

  Timer? _countdownTimer;

  @observable
  bool canResend = true;

  @action
  Future<void> forgotPassword(ForgotPasswordParam data) async {
    isLoading = true;

    final result = await passwordResetRepository.forgotPassword(data);

    result.fold(
      (success) async {
        serverError = false;
        final nowStr = DateTime.now().toIso8601String();
        await localStorageService.put(
          LocalStorageConstant.timeSendCodeEmailresetPassword,
          nowStr,
        );
        resultMessageService.showMessageSuccess(
          TextConstant.sucessSendCodEmailTitle,
          TextConstant.sucessSendCodEmailMessage,
        );
        _startCountdown(DateTime.now());
      },
      (failure) {
        serverError = true;
        _stopTimerAndReset();
        resultMessageService.showMessageError(
          RestException.getErrorMessage(failure),
        );
      },
    );

    isLoading = false;
  }

  @action
  Future<void> verifyOtp(VerifyEmailParam data) async {
    isLoading = true;

    final result = await passwordResetRepository.verifyOtp(data);

    result.fold(
      (success) async {
        serverError = false;
        _stopTimerAndReset();
        resultMessageService.showMessageSuccess(
          TextConstant.sucessVerifyCodTitle,
          TextConstant.sucessVerifyCodMessage,
        );
      },
      (failure) {
        serverError = true;
        resultMessageService.showMessageError(
          RestException.getErrorMessage(failure),
        );
      },
    );

    isLoading = false;
  }

  @action
  Future<void> resetPassword(ResetPasswordParam data) async {
    isLoading = true;

    final result = await passwordResetRepository.resetPassword(data);

    result.fold(
      (success) async {
        serverError = false;
        _stopTimerAndReset();
        resultMessageService.showMessageSuccess(
          TextConstant.sucessResetPasswordTitle,
          TextConstant.sucessResetPasswordMessage,
        );
      },
      (failure) {
        serverError = true;
        resultMessageService.showMessageError(
          RestException.getErrorMessage(failure),
        );
      },
    );

    isLoading = false;
  }

  @action
  Future<void> loadTime() async {
    final String? savedTimeStr = await localStorageService.get(
      LocalStorageConstant.timeSendCodeEmailresetPassword,
    );

    if (savedTimeStr == null) {
      _stopTimerAndReset();
      return;
    }

    final savedTime = DateTime.parse(savedTimeStr);
    _startCountdown(savedTime);
  }

  void _startCountdown(DateTime startTime) {
    _countdownTimer?.cancel();
    canResend = false;

    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final now = DateTime.now();
      final difference = now.difference(startTime).inSeconds;

      const maxDuration = 90;
      final remainingSeconds = maxDuration - difference;

      if (remainingSeconds <= 0) {
        _stopTimerAndReset();
      } else {
        final minutes = (remainingSeconds / 60).floor().toString().padLeft(
          2,
          '0',
        );
        final seconds = (remainingSeconds % 60).toString().padLeft(2, '0');
        time = "$minutes:$seconds";
      }
    });
  }

  void _stopTimerAndReset() {
    _countdownTimer?.cancel();
    _countdownTimer = null;
    time = "00:00";
    canResend = true;
    localStorageService.delete(
      LocalStorageConstant.timeSendCodeEmailresetPassword,
    );
  }
}
