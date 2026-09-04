import 'dart:typed_data';

import 'package:gestop/app/features/home/domain/entities/extrato_acerto_entity.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class ExtratoAcertoRepository {
  AsyncResult<List<ExtratoAcertoEntity>> listMe();
  AsyncResult<Uint8List> getPdfByAcertoId(int param);
}
