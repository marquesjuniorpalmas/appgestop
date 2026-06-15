// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dio/dio.dart';
import 'package:gestop/app/core/errors/error_handler.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/models/notificacao_model.dart';
import 'package:result_dart/result_dart.dart';

import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/features/home/domain/entities/notificacao_entity.dart';

import '../../domain/repository/notificacao_repository.dart';

class NotificacaoRepositoryImpl implements NotificacaoRepository {
  final ClientService clientService;
  NotificacaoRepositoryImpl({required this.clientService});
  @override
  AsyncResult<List<NotificacaoEntity>> listMe() async {
    try {
      final Response response = await clientService.get(
        "${ApiBackend.notification}/listar-me",
        requiresAuth: true,
      );
      final List<dynamic> result = response.data['data'];

      return Success(
        result
            .map(
              (item) => NotificacaoModel.fromJson(item as Map<String, dynamic>),
            )
            .toList(),
      );
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorNofticationListMessage,
        ),
      );
    }
  }

  @override
  AsyncResult<List<NotificacaoEntity>> markAllAsRead() async {
    try {
      final Response response = await clientService.patch(
        '${ApiBackend.notification}/marcar-todas-lidas/',
        null,
        requiresAuth: true,
      );
      final List<dynamic> result = response.data['data'];
      return Success(
        result
            .map(
              (item) => NotificacaoModel.fromJson(item as Map<String, dynamic>),
            )
            .toList(),
      );
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorNofticationUpdateMessage,
        ),
      );
    }
  }

  @override
  AsyncResult<NotificacaoEntity> markAsRead(int param) async {
    try {
      final Response response = await clientService.patch(
        '${ApiBackend.notification}/marcar-lida/$param',
        null,
        requiresAuth: true,
      );
      final NotificacaoModel notificacao = NotificacaoModel.fromJson(
        response.data['data'],
      );
      return Success(notificacao);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorNofticationUpdateMessage,
        ),
      );
    }
  }
}
