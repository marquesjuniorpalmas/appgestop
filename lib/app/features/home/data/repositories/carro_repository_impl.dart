// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dio/dio.dart';
import 'package:gestop/app/core/errors/error_handler.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/models/carro_carta_verde_model.dart';
import 'package:gestop/app/features/home/data/models/carro_geral_model.dart';
import 'package:gestop/app/features/home/domain/entities/carro_geral_entity.dart';
import 'package:result_dart/result_dart.dart';

import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/features/home/domain/entities/carro_carta_verde_entity.dart';

import '../../domain/repository/carro_repository.dart';

class CarroRepositoryImpl implements CarroRepository {
  final ClientService clientService;
  CarroRepositoryImpl({required this.clientService});

  @override
  AsyncResult<CarroCartaVerdeEntity> showCartaVerde() async {
    try {
      final Response response = await clientService.get(
        '${ApiBackend.car}/carta-verde',
        requiresAuth: true,
      );
      final CarroCartaVerdeModel person = CarroCartaVerdeModel.fromJson(
        response.data['data'],
      );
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
  AsyncResult<CarroGeralEntity> listAll({int page = 1, int perPage=10}) async {
        try {
      final Response response = await clientService.get(
        "${ApiBackend.car}/listar?page=$page&per_page=$perPage",
        requiresAuth: true,
      );
      final resposta = CarroGeralModel.fromJson(
        response.data as Map<String, dynamic>,
      );
      return Success(
        resposta
      );
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorCarsListMessage,
        ),
      );
    }
  }
}
