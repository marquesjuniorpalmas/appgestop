import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:gestop/app/core/errors/error_handler.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/models/extrato_acerto_geral_model.dart';
import 'package:gestop/app/features/home/domain/entities/extrato_acerto_geral_entity.dart';
import 'package:result_dart/result_dart.dart';

import '../../domain/repository/extrato_acerto_repository.dart';

class ExtratoAcertoRepositoryImpl implements ExtratoAcertoRepository {
  final ClientService clientService;
  ExtratoAcertoRepositoryImpl({required this.clientService});

  @override
  AsyncResult<ExtratoAcertoGeralEntity> listMe({int page = 1}) async {
    try {
      final Response response = await clientService.get(
        "${ApiBackend.hits}/extratos?page=$page",
        requiresAuth: true,
      );
      final resposta = ExtratoAcertoGeralModel.fromJson(
        response.data as Map<String, dynamic>,
      );
      return Success(
        resposta
      );
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorExtractListMessage,
        ),
      );
    }
  }

  @override
  AsyncResult<Uint8List> getPdfByAcertoId(int param) async {
    try {
      final Response response = await clientService.get(
        "${ApiBackend.hits}/pdf/$param",
        requiresAuth: true,
        responseType: ResponseType.bytes,
      );

      final result = Uint8List.fromList(response.data);
      return Success(result);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorLoadingFileMessage,
        ),
      );
    }
  }
}
