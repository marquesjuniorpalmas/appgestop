import 'package:gestop/app/features/home/domain/entities/tipo_pessoa_entity.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class TipoPessoaRepository {
    AsyncResult<List<TipoPessoaEntity>> listAllActive();
}