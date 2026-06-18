// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/features/home/domain/entities/notificacao_entity.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/features/home/domain/repository/notificacao_repository.dart';

part 'notificacao_viewmodel.g.dart';

class NotificacaoViewmodel = NotificacaoViewmodelBase
    with _$NotificacaoViewmodel;

abstract class NotificacaoViewmodelBase with Store {
  final ResultMessageService resultMessageService;
  final NotificacaoRepository notificacaoRepository;
  NotificacaoViewmodelBase({
    required this.resultMessageService,
    required this.notificacaoRepository,
  });

  @observable
  bool isLoading = false;

  @observable
  bool serverError = false;

  @observable
  List<NotificacaoEntity>? notifications;

  @action
  Future<void> listMe() async {
    isLoading = true;

    final result = await notificacaoRepository.listMe();

    result.fold(
      (success) {
        serverError = false;
        notifications = success;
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
  Future<void> markAsRead(int param) async {
    isLoading = true;

    final result = await notificacaoRepository.markAsRead(param);

    result.fold(
      (success) {
        serverError = false;
        notifications = notifications
            ?.map(
              (notification) => notification.id == param
                  ? notification.copyWith(checked: 'Y')
                  : notification,
            )
            .toList();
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
  Future<void> markAllAsRead() async {
    isLoading = true;

    final result = await notificacaoRepository.markAllAsRead();

    result.fold(
      (success) {
        serverError = false;
        notifications = success;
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
