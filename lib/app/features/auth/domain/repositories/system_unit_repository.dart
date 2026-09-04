import 'package:gestop/app/features/auth/domain/entites/sistem_unit_entity.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class SystemUnitRepository {
  AsyncResult<List<SystemUnitEntity>> listAll();
}