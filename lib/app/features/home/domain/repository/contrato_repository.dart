import 'dart:typed_data';

import 'package:gestop/app/features/home/domain/entities/contrato_geral_entity.dart';
import 'package:gestop/app/features/home/domain/params/contrato/contrato_register_signature_param.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class ContratoRepository {
  AsyncResult<ContratoGeralEntity> listMe({int page = 1});
  AsyncResult<Uint8List> getPdfByContratoId(int param);
  AsyncResult<Unit> registerSignatureMe(ContratoRegisterSignatureParam param);
}
