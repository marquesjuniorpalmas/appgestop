import 'package:gestop/app/features/home/domain/entities/cartao_frota_entity.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class CartaoFrotaRepository {
  AsyncResult<List<CartaoFrotaEntity>> listMe();
}
