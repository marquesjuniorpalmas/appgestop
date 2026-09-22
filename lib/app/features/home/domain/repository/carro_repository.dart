import 'package:gestop/app/features/home/domain/entities/carro_entity.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class CarroRepository {
  AsyncResult<CarroEntity> showCartaVerde();
}