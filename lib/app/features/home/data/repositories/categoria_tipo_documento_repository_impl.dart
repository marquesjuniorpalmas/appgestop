import 'package:dio/dio.dart';
import 'package:gestop/app/core/errors/error_handler.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/models/categoria_tipo_documento_model.dart';
import 'package:gestop/app/features/home/domain/entities/categoria_tipo_documento_entity.dart';
import 'package:result_dart/result_dart.dart';

import '../../domain/repository/categoria_tipo_documento_repository.dart';

class CategoriaTipoDocumentoRepositoryImpl
    implements CategoriaTipoDocumentoRepository {
  final ClientService clientService;
  CategoriaTipoDocumentoRepositoryImpl({required this.clientService});

  @override
  AsyncResult<List<CategoriaTipoDocumentoEntity>> listAllActive() async {
    try {
      final Response response = await clientService.get(
        "${ApiBackend.categoryDocumentType}/listar-ativos",
        requiresAuth: true,
      );
      final List<dynamic> result = response.data['data'];

      return Success(
        result
            .map(
              (item) =>
                  CategoriaTipoDocumentoModel.fromJson(item as Map<String, dynamic>),
            )
            .toList(),
      );
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorCategoryDocumentTypeListMessage,
        ),
      );
    }
  }
}
