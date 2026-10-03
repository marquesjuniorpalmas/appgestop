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

  @computed
  int get currentPage => notificacaoViewmodel.currentPage;

  @computed
  int get totalPages => notificacaoViewmodel.totalPages;

  @action
  Future<void> listMe({int page = 1}) async {
    await notificacaoViewmodel.listMe(page: page);
  }

  @action
  Future<void> markAsRead(int param) async {
    await notificacaoViewmodel.markAsRead(param);
  }

  @action
  Future<void> markAllAsRead({int page = 1}) async {
    await notificacaoViewmodel.markAllAsRead(page: page);
  }

  @action
  Future<void> changePage(int page) async {
    await listMe(page: page);
  }
}
