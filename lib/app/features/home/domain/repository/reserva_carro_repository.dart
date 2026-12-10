import 'package:dio/dio.dart';
import 'package:gestop/app/features/home/domain/entities/reserva_carro_entity.dart';
import 'package:gestop/app/features/home/domain/entities/reserva_carro_geral_entity.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_register.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_update_proof.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_update_return_data.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class ReservaCarroRepository {
  AsyncResult<ReservaCarroGeralEntity> listAllMe({
    int page = 1,
    String? tipoReserva,
    String? statusReserva,
    CancelToken? cancelToken,
  });
  AsyncResult<ReservaCarroEntity> detail(int param);
  AsyncResult<Unit> register(ReservaCarroRegister param);
  AsyncResult<Unit> cancel(int param);
  AsyncResult<Unit> updateProof(ReservaCarroUpdateProof param);
  AsyncResult<Unit> updateReturnDate(ReservaCarroUpdateReturnData param);
}
