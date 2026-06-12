// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dio/dio.dart';
import 'package:gestop/app/core/errors/error_handler.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/mappers/user_player_id_mapper.dart';
import 'package:gestop/app/features/home/data/models/user_model.dart';
import 'package:gestop/app/features/home/domain/params/user/update_player_id_param.dart';
import 'package:result_dart/result_dart.dart';

import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/features/home/domain/entities/user_entity.dart';

import '../../domain/repository/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final ClientService clientService;
  UserRepositoryImpl({required this.clientService});

  @override
  AsyncResult<UserEntity> getUser() async {
    try {
      final Response response = await clientService.get(
        '${ApiBackend.user}/detalhes',
        requiresAuth: true,
      );
      final UserModel user = UserModel.fromJson(response.data['data']);
      return Success(user);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(e, TextConstant.errorUserDetailMessage),
      );
    }
  }

  @override
  AsyncResult<UserEntity> updatePlayerId(UpdatePlayerIdParam param) async {
    try {
      final Response response = await clientService.patch(
        '${ApiBackend.user}/salvar-player-id',
        param.toMap(),
        requiresAuth: true,
      );
      final UserModel user = UserModel.fromJson(response.data['data']);
      return Success(user);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorUpdatePlayerIdMessage,
        ),
      );
    }
  }
}
