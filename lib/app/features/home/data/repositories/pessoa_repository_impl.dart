// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dio/dio.dart';
import 'package:gestop/app/core/errors/error_handler.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/models/pessoa_model.dart';
import 'package:result_dart/result_dart.dart';

import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/features/home/domain/entities/pessoa_entity.dart';

import '../../domain/repository/pessoa_repository.dart';

class PessoaRepositoryImpl implements PessoaRepository {
  final ClientService clientService;
  PessoaRepositoryImpl({required this.clientService});

  @override
  AsyncResult<PessoaEntity> showTvdeCard() async {
    try {
      final Response response = await clientService.get(
        '${ApiBackend.person}/tvde-card',
        requiresAuth: true,
      );
      final PessoaModel person = PessoaModel.fromJson(response.data['data']);
      return Success(person);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorDocumentDetailMessage,
        ),
      );
    }
  }

  @override
  AsyncResult<PessoaEntity> showGeneralInformation() async {
    try {
      final Response response = await clientService.get(
        '${ApiBackend.person}/general-information',
        requiresAuth: true,
      );
      final PessoaModel person = PessoaModel.fromJson(response.data['data']);
      return Success(person);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorDataDetailMessagem,
        ),
      );
    }
  }

  @override
  AsyncResult<PessoaEntity> showGestaoFrota() async {
    try {
      final Response response = await clientService.get(
        '${ApiBackend.person}/gestao-frota',
        requiresAuth: true,
      );
      final PessoaModel person = PessoaModel.fromJson(response.data['data']);
      return Success(person);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorDataDetailMessagem,
        ),
      );
    }
  }

  @override
  AsyncResult<Unit> updatePersonType(int param) async {
    try {
      await clientService.patch('${ApiBackend.person}/update-tipo-pessoa', {
        'tipo_pessoa_id': param,
      }, requiresAuth: true);

      return Success(unit);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorUpdatePersonTypeMessage,
        ),
      );
    }
  }
}
