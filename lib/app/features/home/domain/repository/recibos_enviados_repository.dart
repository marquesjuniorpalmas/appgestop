import 'package:gestop/app/features/home/domain/params/recibos_enviados/recibos_enviados_register_param.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class RecibosEnviadosRepository {
  AsyncResult<Unit> registerMe(
    RecibosEnviadosRegisterParam param,
  );
}
