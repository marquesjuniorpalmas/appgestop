// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/params/recibos_enviados/recibos_enviados_register_param.dart';
import 'package:gestop/app/features/home/domain/params/recibos_enviados/recibos_enviados_update_file_param.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/features/home/domain/repository/recibos_enviados_repository.dart';

part 'recibos_enviados_viewmodels.g.dart';

class RecibosEnviadosViewmodels = RecibosEnviadosViewmodelsBase
    with _$RecibosEnviadosViewmodels;

abstract class RecibosEnviadosViewmodelsBase with Store {
  final ResultMessageService resultMessageService;
  final RecibosEnviadosRepository recibosEnviadosRepository;
  RecibosEnviadosViewmodelsBase({
    required this.resultMessageService,
    required this.recibosEnviadosRepository,
  });

  @observable
  bool isLoading = false;

  @observable
  bool serverError = false;

  @action
  Future<void> registerMe(RecibosEnviadosRegisterParam data) async {
    isLoading = true;

    final result = await recibosEnviadosRepository.registerMe(data);

    result.fold(
      (success) async {
        serverError = false;
        resultMessageService.showMessageSuccess(
          TextConstant.sucessRegisterReceiptsInvoiceTitle,
          TextConstant.sucessRegisterReceiptsInvoiceMessage,
        );
      },
      (failure) {
        serverError = true;
        resultMessageService.showMessageError(
          RestException.getErrorMessage(failure),
        );
      },
    );

    isLoading = false;
  }

  @action
  Future<void> updateDocumento(RecibosEnviadosUpdateFileParam data) async {
    isLoading = true;

    final result = await recibosEnviadosRepository.updateDocumento(data);

    result.fold(
      (success) async {
        serverError = false;
        resultMessageService.showMessageSuccess(
          TextConstant.sucessUpdateReceiptsInvoiceTitle,
          TextConstant.sucessUpdateReceiptsInvoiceMessage,
        );
      },
      (failure) {
        serverError = true;
        resultMessageService.showMessageError(
          RestException.getErrorMessage(failure),
        );
      },
    );

    isLoading = false;
  }
}
