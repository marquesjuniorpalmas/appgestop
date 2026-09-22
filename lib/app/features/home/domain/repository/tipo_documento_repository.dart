import 'package:gestop/app/features/home/domain/entities/tipo_documento_entity.dart';
import 'package:gestop/app/features/home/domain/entities/tipo_documento_geral_entity.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class TipoDocumentoRepository {
  AsyncResult<List<TipoDocumentoEntity>> listAllActiveByCategory(String param);
  AsyncResult<TipoDocumentoGeralEntity> generalInformations();
}
