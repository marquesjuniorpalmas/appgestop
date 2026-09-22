// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:gestop/app/core/errors/error_handler.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/features/home/data/models/conta_model.dart';
import 'package:result_dart/result_dart.dart';

import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/features/home/domain/params/conta/conta_read_ia_param.dart';

import '../../domain/repository/conta_repository.dart';

class ContaRepositoryImpl implements ContaRepository {
  final ClientService clientService;
  ContaRepositoryImpl({required this.clientService});

  @override
  AsyncResult<ContaReadIaParam> readDocsIa(File param) async {
    try {
      final bytes = await param.readAsBytes();
      final FormData formData = FormData.fromMap({
        'documento': MultipartFile.fromBytes(
          bytes,
          filename: param.path.split('/').last,
        ),
      });

      final Response response = await clientService.post(
        "${ApiBackend.financialAccount}/ler",
        formData,
        requiresAuth: true,
        contentType: 'multipart/form-data',
      );

      final ContaModel financialAccount = ContaModel.fromJson(
        response.data['data'],
      );

      return Success(financialAccount);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          e.response?.data?['error']?.toString(),
        ),
      );
    }
  }
}
