// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dio/dio.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/features/home/data/models/tipo_documento_model.dart';
import 'package:result_dart/result_dart.dart';

import 'package:gestop/app/core/errors/error_handler.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/tipo_documento_entity.dart';

import '../../domain/repository/tipo_documento_repository.dart';

class TipoDocumentoRepositoryImpl implements TipoDocumentoRepository {
  final ClientService clientService;
  TipoDocumentoRepositoryImpl({
    required this.clientService,
  });

  @override
  AsyncResult<List<TipoDocumentoEntity>> listAllActiveByCategory(String param) async {
    try {
      final Response response = await clientService.get(
        "${ApiBackend.documentType}/listar-ativos-categoria/$param",
        requiresAuth: true,
      );
      final List<dynamic> result = response.data['data'];

      return Success(
        result
            .map(
              (item) => TipoDocumentoModel.fromJson(item as Map<String, dynamic>),
            )
            .toList(),
      );
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorDocumentTypeListMessage,
        ),
      );
    }
  }
}
