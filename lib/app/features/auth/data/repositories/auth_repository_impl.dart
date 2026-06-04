// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dio/dio.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/auth/data/mappers/auth_mapper.dart';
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
        RestException(
          message: TextConstant.errorLoginMessage,
          statusCode: e.response?.statusCode ?? 500,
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
        RestException(
          message: TextConstant.errorLogoutMessage,
          statusCode: e.response?.statusCode ?? 500,
        ),
      );
    }
  }
}
