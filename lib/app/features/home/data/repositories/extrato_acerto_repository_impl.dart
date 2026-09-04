import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:gestop/app/core/errors/error_handler.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/models/extrato_acerto_model.dart';
import 'package:gestop/app/features/home/domain/entities/extrato_acerto_entity.dart';
import 'package:result_dart/result_dart.dart';

import '../../domain/repository/extrato_acerto_repository.dart';

class ExtratoAcertoRepositoryImpl implements ExtratoAcertoRepository {
  final ClientService clientService;
  ExtratoAcertoRepositoryImpl({required this.clientService});

  @override
  AsyncResult<List<ExtratoAcertoEntity>> listMe() async {
    try {
      final Response response = await clientService.get(
        "${ApiBackend.hits}/extratos",
        requiresAuth: true,
      );
      final List<dynamic> result = response.data['data'];

      return Success(
        result
            .map(
              (item) =>
                  ExtratoAcertoModel.fromJson(item as Map<String, dynamic>),
            )
            .toList(),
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
        "${ApiBackend.hits}/$param/pdf",
        requiresAuth: true,
        responseType: ResponseType.bytes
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
