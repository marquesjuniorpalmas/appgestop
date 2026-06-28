// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dio/dio.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/auth/data/mappers/password_reset_mapper.dart';
import 'package:result_dart/result_dart.dart';

import 'package:gestop/app/core/errors/error_handler.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/features/auth/domain/params/forgot_password_param.dart';
import 'package:gestop/app/features/auth/domain/params/reset_password_param.dart';
import 'package:gestop/app/features/auth/domain/params/verify_email_param.dart';

import '../../domain/repositories/password_reset_repository.dart';

class PasswordResetRepositoryImpl implements PasswordResetRepository {
  final ClientService clientService;
  PasswordResetRepositoryImpl({required this.clientService});

  @override
  AsyncResult<Unit> forgotPassword(ForgotPasswordParam param) async {
    try {
      await clientService.post("${ApiBackend.password}/forgot", param.toMap());
      return Success(unit);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(e, TextConstant.errorForgotPassword),
      );
    }
  }

  @override
  AsyncResult<Unit> resetPassword(ResetPasswordParam param) async {
    try {
      await clientService.post("${ApiBackend.password}/reset", param.toMap());
      return Success(unit);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(e, TextConstant.errorResetPassword),
      );
    }
  }

  @override
  AsyncResult<Unit> verifyOtp(VerifyEmailParam param) async {
    try {
      await clientService.post("${ApiBackend.password}/verify", param.toMap());
      return Success(unit);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(e, TextConstant.errorVerifyEmail),
      );
    }
  }
}
