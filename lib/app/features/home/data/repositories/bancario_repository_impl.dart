// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dio/dio.dart';
import 'package:gestop/app/core/errors/error_handler.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/models/bancario_model.dart';
import 'package:result_dart/result_dart.dart';

import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/features/home/domain/entities/bancario_entity.dart';

import '../../domain/repository/bancario_repository.dart';

class BancarioRepositoryImpl implements BancarioRepository {
      final ClientService clientService;
  BancarioRepositoryImpl({
    required this.clientService,
  });
  @override
  AsyncResult<BancarioEntity> showMe() async{

    try {
      final Response response = await clientService.get(
        '${ApiBackend.banking}/detalhar',
        requiresAuth: true,
      );
      final BancarioModel person = BancarioModel.fromJson(response.data['data']);
      return Success(person);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(e, TextConstant.errorDataDetailMessagem),
      );
    }
  }

}
