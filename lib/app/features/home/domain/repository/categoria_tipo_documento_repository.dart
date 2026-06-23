import 'package:gestop/app/features/home/domain/entities/categoria_tipo_documento_entity.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class CategoriaTipoDocumentoRepository {
    AsyncResult<List<CategoriaTipoDocumentoEntity>> listAllActive();
}