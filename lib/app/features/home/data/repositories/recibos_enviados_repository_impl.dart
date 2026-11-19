// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dio/dio.dart';
import 'package:gestop/app/core/errors/error_handler.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/mappers/recibos_enviados_mapper.dart';
import 'package:gestop/app/features/home/domain/params/recibos_enviados/recibos_enviados_update_file_param.dart';
import 'package:result_dart/result_dart.dart';

import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/features/home/domain/params/recibos_enviados/recibos_enviados_register_param.dart';

import '../../domain/repository/recibos_enviados_repository.dart';

class RecibosEnviadosRepositoryImpl implements RecibosEnviadosRepository {
  final ClientService clientService;
  RecibosEnviadosRepositoryImpl({required this.clientService});

  @override
  AsyncResult<Unit> registerMe(RecibosEnviadosRegisterParam param) async {
    try {
      final FormData formData = FormData.fromMap({
        ...param.toMap(),
        'documento': MultipartFile.fromBytes(
          await param.documento.readAsBytes(),
          filename: param.documento.path.split('/').last,
        ),
      });

      await clientService.post(
        "${ApiBackend.receiptsSent}/registro",
        formData,
        requiresAuth: true,
        contentType: 'multipart/form-data',
      );

      return Success(unit);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorReceiptsInvoiceSaveMessage,
        ),
      );
    }
  }

  @override
  AsyncResult<Unit> updateDocumento(
    RecibosEnviadosUpdateFileParam param,
  ) async {
    try {
      final FormData formData = FormData.fromMap({
        'documento': MultipartFile.fromBytes(
          await param.documento.readAsBytes(),
          filename: param.documento.path.split('/').last,
        ),
      });

      await clientService.post(
        "${ApiBackend.receiptsSent}/atualizar-arquivo/${param.id}",
        formData,
        requiresAuth: true,
        contentType: 'multipart/form-data',
      );
      return Success(unit);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorReceiptsInvoiceSaveMessage,
        ),
      );
    }
  }
}
