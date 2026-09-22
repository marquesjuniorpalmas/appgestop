// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dio/dio.dart';
import 'package:gestop/app/core/errors/error_handler.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/models/carro_model.dart';
import 'package:result_dart/result_dart.dart';

import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/features/home/domain/entities/carro_entity.dart';

import '../../domain/repository/carro_repository.dart';

class CarroRepositoryImpl implements CarroRepository {
  final ClientService clientService;
  CarroRepositoryImpl({required this.clientService});

  @override
  AsyncResult<CarroEntity> showCartaVerde() async {
    try {
      final Response response = await clientService.get(
        '${ApiBackend.car}/carta-verde',
        requiresAuth: true,
      );
      final CarroModel person = CarroModel.fromJson(response.data['data']);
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
}
