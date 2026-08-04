// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dio/dio.dart';
import 'package:gestop/app/core/errors/error_handler.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/auth/data/mappers/auth_mapper.dart';
import 'package:gestop/app/features/auth/domain/params/auth_register_param.dart';
import 'package:gestop/app/features/auth/domain/params/auth_token_param.dart';
import 'package:result_dart/result_dart.dart';

import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/features/auth/domain/params/auth_login_param.dart';

import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final ClientService clientService;
  AuthRepositoryImpl({required this.clientService});

  @override
  AsyncResult<String> login(AuthLoginParam data) async {
    try {
      final Response response = await clientService.post(
        "${ApiBackend.baseUrl}/login",
        data.toMap(),
      );
      final String result = response.data['token'];
      return Success(result);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorLoginMessage,
          isLogin: true,
        ),
      );
    }
  }

  @override
  AsyncResult<Unit> logout() async {
    try {
      await clientService.post(
        "${ApiBackend.baseUrl}/logout",
        null,
        requiresAuth: true,
      );
      return Success(unit);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(e, TextConstant.errorLogoutMessage),
      );
    }
  }

  @override
  AsyncResult<bool> validatingToken(AuthTokenParam data) async {
    try {
      final Response response = await clientService.post(
        "${ApiBackend.baseUrl}/validar-token",
        data.toMap(),
      );
      final bool result = response.data;
      return Success(result);
    } on DioException catch (e) {
      return Failure(ErrorHandler.handleDioException(e, null));
    }
  }

  @override
  AsyncResult<Unit> register(AuthRegisterParam data) async {
    try {
      await clientService.post("${ApiBackend.baseUrl}/register", data.toMap());
      return Success(unit);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(e, TextConstant.errorRegisterMessage),
      );
    }
  }

  @override
  AsyncResult<Unit> deleteAccount() async {
    try {
      await clientService.patch(
        "${ApiBackend.baseUrl}/deactivate-account",
        null,
        requiresAuth: true,
      );
      return Success(unit);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(e, TextConstant.errorDeleteAccountMessage),
      );
    }
  }
}
