// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dio/dio.dart';
import 'package:gestop/app/core/errors/error_handler.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/mappers/reserva_carro_mapper.dart';
import 'package:gestop/app/features/home/data/models/reserva_carro_geral_model.dart';
import 'package:gestop/app/features/home/data/models/reserva_carro_model.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_register.dart';
import 'package:result_dart/result_dart.dart';

import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/features/home/domain/entities/reserva_carro_entity.dart';
import 'package:gestop/app/features/home/domain/entities/reserva_carro_geral_entity.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_update_proof.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_update_return_data.dart';

import '../../domain/repository/reserva_carro_repository.dart';

class ReservaCarroRepositoryImpl implements ReservaCarroRepository {
  final ClientService clientService;
  ReservaCarroRepositoryImpl({required this.clientService});

  @override
  AsyncResult<Unit> cancel(int param) async {
    try {
      await clientService.patch(
        "${ApiBackend.carReservation}/cancelar/$param",
        null,
        requiresAuth: true,
      );
      return Success(unit);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorReservedCarCancelMessage,
        ),
      );
    }
  }

  @override
  AsyncResult<ReservaCarroEntity> detail(int param) async {
    try {
      final Response response = await clientService.get(
        '${ApiBackend.carReservation}/detalhes',
        requiresAuth: true,
      );
      final ReservaCarroModel carReservation = ReservaCarroModel.fromJson(
        response.data['data'],
      );
      return Success(carReservation);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.erroReservedCarsDetailMessage,
        ),
      );
    }
  }

  @override
  AsyncResult<ReservaCarroGeralEntity> listAllMe({
    int page = 1,
    String? tipoReserva,
    String? statusReserva,
    CancelToken? cancelToken,
  }) async {
    try {
      final Response response = await clientService.get(
        "${ApiBackend.carReservation}/listar-me?page=$page&tipo_reserva=$tipoReserva&status_reserva=$statusReserva",
        requiresAuth: true,
        cancelToken: cancelToken,
      );
      final resposta = ReservaCarroGeralModel.fromJson(
        response.data as Map<String, dynamic>,
      );
      return Success(resposta);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel ||
          (cancelToken?.isCancelled ?? false)) {
        return const Success(
          ReservaCarroGeralEntity(data: [], pagination: null),
        );
      }
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.erroReservedCarsListMessage,
        ),
      );
    }
  }

  @override
  AsyncResult<Unit> updateProof(ReservaCarroUpdateProof param) async {
    try {
      final FormData formData = FormData.fromMap({
        'comprovante': MultipartFile.fromBytes(
          await param.comprovante.readAsBytes(),
          filename: param.comprovante.path.split('/').last,
        ),
      });

      await clientService.post(
        "${ApiBackend.carReservation}/comprovante/${param.id}",
        formData,
        requiresAuth: true,
        contentType: 'multipart/form-data',
      );

      return Success(unit);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorReservedCarUpdateProofMessage,
        ),
      );
    }
  }

  @override
  AsyncResult<Unit> updateReturnDate(ReservaCarroUpdateReturnData param) async {
    try {
      await clientService.patch(
        "${ApiBackend.carReservation}/data-devolucao/${param.id}",
        {'data_devolucao': param.dataDevolucao},
        requiresAuth: true,
      );
      return Success(unit);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorReservedCarUpdateReturnDateMessage,
        ),
      );
    }
  }

  @override
  AsyncResult<Unit> register(ReservaCarroRegister param) async {
    try {
      await clientService.post(
        "${ApiBackend.carReservation}/registro",
        requiresAuth: true,
        param.toMap(),
      );
      return Success(unit);
    } on DioException catch (e) {
      return Failure(
        ErrorHandler.handleDioException(
          e,
          TextConstant.errorReservedCarRegisterMessage,
        ),
      );
    }
  }
}
