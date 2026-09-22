import 'package:gestop/app/features/home/domain/entities/bancario_entity.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class BancarioRepository {
  AsyncResult<BancarioEntity> showMe();
}
