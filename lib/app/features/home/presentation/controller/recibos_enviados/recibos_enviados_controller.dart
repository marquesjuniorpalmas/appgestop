// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/features/home/domain/params/recibos_enviados/recibos_enviados_register_param.dart';
import 'package:gestop/app/features/home/domain/params/recibos_enviados/recibos_enviados_update_file_param.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/features/home/presentation/viewmodels/recibos_enviados/recibos_enviados_viewmodels.dart';

part 'recibos_enviados_controller.g.dart';

class RecibosEnviadosController = RecibosEnviadosControllerBase
    with _$RecibosEnviadosController;

abstract class RecibosEnviadosControllerBase with Store {
  final RecibosEnviadosViewmodels recibosEnviadosViewmodels;
  RecibosEnviadosControllerBase({required this.recibosEnviadosViewmodels});

  @computed
  bool get isLoading => recibosEnviadosViewmodels.isLoading;

  @computed
  bool get isServerError => recibosEnviadosViewmodels.serverError;

  Future<void> registerMe(RecibosEnviadosRegisterParam params) async {
    await recibosEnviadosViewmodels.registerMe(params);
  }

  Future<void> updateDocumento(RecibosEnviadosUpdateFileParam params) async {
    await recibosEnviadosViewmodels.updateDocumento(params);
  }
}
