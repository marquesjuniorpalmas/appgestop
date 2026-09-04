// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dio/dio.dart';
import 'package:gestop/app/core/errors/error_handler.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/auth/data/models/system_unit_model.dart';
import 'package:result_dart/result_dart.dart';

import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/features/auth/domain/entites/sistem_unit_entity.dart';

import '../../domain/repositories/system_unit_repository.dart';

class SystemUnitRepositoryImpl implements SystemUnitRepository {
  final ClientService clientService;
  SystemUnitRepositoryImpl({required this.clientService});

  @override
  AsyncResult<List<SystemUnitEntity>> listAll() async {
    try {
      final Response response = await clientService.get(
        "${ApiBackend.systemUnit}/listar",
      );
      final List<dynamic> result = response.data['data'];

      return Success(
        result
            .map(
              (item) =>
                  SystemUnitModel.fromJson(item as Map<String, dynamic>),
            )
            .toList(),
      );
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorSystemUnitListMessage,
        ),
      );
    }
  }
}
