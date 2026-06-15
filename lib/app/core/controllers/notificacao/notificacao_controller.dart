// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/features/home/domain/entities/notificacao_entity.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/features/home/presentation/viewmodels/notificacao/notificacao_viewmodel.dart';

part 'notificacao_controller.g.dart';

class NotificacaoController = NotificacaoControllerBase
    with _$NotificacaoController;

abstract class NotificacaoControllerBase with Store {
  final NotificacaoViewmodel notificacaoViewmodel;
  NotificacaoControllerBase({required this.notificacaoViewmodel});

  @computed
  bool get isLoading => notificacaoViewmodel.isLoading;

  @computed
  bool get isServerError => notificacaoViewmodel.serverError;

  @computed
  List<NotificacaoEntity>? get notifications =>
      notificacaoViewmodel.notifications;

  @computed
  int get length => notificacaoViewmodel.notifications?.length ?? 0;

  @computed
  int get lengthNotChecked {
    final list = notificacaoViewmodel.notifications;
    if (list == null) return 0;

    return list.where((n) => n.checked == 'N').length;
  }

  @action
  Future<void> listMe() async {
    await notificacaoViewmodel.listMe();
  }

  @action
  Future<void> markAsRead(int param) async {
    await notificacaoViewmodel.markAsRead(param);
  }

  @action
  Future<void> markAllAsRead() async {
    await notificacaoViewmodel.markAllAsRead();
  }
}
