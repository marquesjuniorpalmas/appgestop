// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dio/dio.dart';
import 'package:gestop/app/core/errors/error_handler.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/models/pessoa_documento_model.dart';
import 'package:result_dart/result_dart.dart';

import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/features/home/data/mappers/pessoa_documento_mapper.dart';
import 'package:gestop/app/features/home/domain/entities/pessoa_documento_entity.dart';
import 'package:gestop/app/features/home/domain/params/pessoa_documento/pessoa_documento_register_param.dart';

import '../../domain/repository/pessoa_documento_repository.dart';

class PessoaDocumentoRepositoryImpl implements PessoaDocumentoRepository {
  final ClientService clientService;
  PessoaDocumentoRepositoryImpl({required this.clientService});

  @override
  AsyncResult<PessoaDocumentoEntity> registerMe(
    PessoaDocumentoRegisterParam param,
  ) async {
    try {
      final FormData formData = FormData.fromMap({
        ...param.toMap(),
        'documento': MultipartFile.fromBytes(
          await param.documento.readAsBytes(),
          filename: param.documento.path.split('/').last,
        ),
      });

      final Response response = await clientService.post(
        "${ApiBackend.pessoaDocumento}/registrar-me",
        formData,
        requiresAuth: true,
        contentType: 'multipart/form-data',
      );

      final PessoaDocumentoModel pessoaDocumento =
          PessoaDocumentoModel.fromJson(response.data['data']);

      return Success(pessoaDocumento);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorPessoaDocumentoSaveMessage,
        ),
      );
    }
  }
}
