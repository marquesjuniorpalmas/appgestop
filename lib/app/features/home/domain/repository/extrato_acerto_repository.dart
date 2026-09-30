import 'dart:typed_data';
import 'package:gestop/app/features/home/domain/entities/extrato_acerto_geral_entity.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class ExtratoAcertoRepository {
  AsyncResult<ExtratoAcertoGeralEntity> listMe({int page = 1});
  AsyncResult<Uint8List> getPdfByAcertoId(int param);
}
