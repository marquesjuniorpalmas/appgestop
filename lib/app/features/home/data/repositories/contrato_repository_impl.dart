// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:gestop/app/core/errors/error_handler.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/models/contrato_geral_model.dart';
import 'package:gestop/app/features/home/domain/entities/contrato_geral_entity.dart';
import 'package:gestop/app/features/home/domain/params/contrato/contrato_register_signature_param.dart';
import 'package:result_dart/result_dart.dart';

import 'package:gestop/app/core/services/client/client_service.dart';

import '../../domain/repository/contrato_repository.dart';

class ContratoRepositoryImpl implements ContratoRepository {
  final ClientService clientService;
  ContratoRepositoryImpl({required this.clientService});

  @override
  AsyncResult<Uint8List> getPdfByContratoId(int param) async {
    try {
      final Response response = await clientService.get(
        "${ApiBackend.contract}/gerar/$param",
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

  @override
  AsyncResult<ContratoGeralEntity> listMe({int page = 1}) async {
    try {
      final Response response = await clientService.get(
        "${ApiBackend.contract}/listar?page=$page",
        requiresAuth: true,
      );
      final resposta = ContratoGeralModel.fromJson(
        response.data as Map<String, dynamic>,
      );
      return Success(
        resposta
      );
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorContractListMessage,
        ),
      );
    }
  }

  @override
  AsyncResult<Unit> registerSignatureMe(ContratoRegisterSignatureParam param) async{
      try {
      final FormData formData = FormData.fromMap({
        'assinatura': MultipartFile.fromBytes(
          await param.assinatura.readAsBytes(),
          filename: param.assinatura.path.split('/').last,
        ),
      });

      await clientService.post(
        "${ApiBackend.contract}/assinatura/${param.id}",
        formData,
        requiresAuth: true,
        contentType: 'multipart/form-data',
      );

      return Success(unit);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorContractSignatureMessage,
        ),
      );
    }
  }
}
