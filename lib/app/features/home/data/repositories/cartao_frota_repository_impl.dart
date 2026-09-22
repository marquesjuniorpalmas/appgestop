// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dio/dio.dart';
import 'package:gestop/app/core/errors/error_handler.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/models/cartao_frota_model.dart';
import 'package:result_dart/result_dart.dart';

import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/features/home/domain/entities/cartao_frota_entity.dart';

import '../../domain/repository/cartao_frota_repository.dart';

class CartaoFrotaRepositoryImpl implements CartaoFrotaRepository {
    final ClientService clientService;
  CartaoFrotaRepositoryImpl({
    required this.clientService,
  });

  @override
  AsyncResult<List<CartaoFrotaEntity>> listMe() async{
    try {
      final Response response = await clientService.get(
        '${ApiBackend.fleetCard}/listar',
        requiresAuth: true,
      );
      final List<dynamic> result = response.data['data'];

      return Success(
        result
            .map(
              (item) =>
                  CartaoFrotaModel.fromJson(item as Map<String, dynamic>),
            )
            .toList(),
      );
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorDocumentFleetCardListMessage,
        ),
      );
    }
  }

}
