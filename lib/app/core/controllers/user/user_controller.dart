// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:mobx/mobx.dart';

import 'package:gestop/app/core/services/notification/notification_service.dart';
import 'package:gestop/app/features/home/domain/entities/user_entity.dart';
import 'package:gestop/app/features/home/domain/params/user/update_player_id_param.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/user/user_viewmodel.dart';

part 'user_controller.g.dart';

class UserController = UserControllerBase with _$UserController;

abstract class UserControllerBase with Store {
  final UserViewmodel userViewmodel;
  final NotificationService notificationService;

  UserControllerBase({
    required this.userViewmodel,
    required this.notificationService,
  });

  @computed
  bool get isLoading => userViewmodel.isLoading;

  @computed
  bool get isServerError => userViewmodel.serverError;

  @computed
  UserEntity? get user => userViewmodel.user;

  @computed
  bool get hasPlayerId =>
      userViewmodel.user?.playerId != null &&
      userViewmodel.user!.playerId!.trim().isNotEmpty;

  @action
  Future<void> details() async {
    await userViewmodel.details();
  }

  @action
  Future<void> clean() async {
    userViewmodel.clean();
  }

  @action
  Future<void> syncPlayerIdByNotification() async {
    final subscriptionId = await notificationService.getSubscriptionId(
      user?.playerId,
    );

    if (subscriptionId == null) {
      return;
    }

    await userViewmodel.updatePlayerId(
      UpdatePlayerIdParam(playerId: subscriptionId),
    );
  }
}