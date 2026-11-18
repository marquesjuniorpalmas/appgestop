import 'package:gestop/app/features/home/domain/entities/carro_carta_verde_entity.dart';
import 'package:gestop/app/features/home/domain/entities/carro_geral_entity.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class CarroRepository {
  AsyncResult<CarroCartaVerdeEntity> showCartaVerde();
  AsyncResult<CarroGeralEntity> listAll({int page = 1, int perPage=10});
}
