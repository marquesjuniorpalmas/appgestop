// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/features/home/domain/entities/user_entity.dart';
import 'package:gestop/app/features/home/domain/params/user/update_player_id_param.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/features/home/presentation/viewmodels/user/user_viewmodel.dart';

part 'user_controller.g.dart';

class UserController = UserControllerBase with _$UserController;

abstract class UserControllerBase with Store {
  final UserViewmodel userViewmodel;
  UserControllerBase({required this.userViewmodel});

  @computed
  bool get isLoading => userViewmodel.isLoading;

  @computed
  bool get isServerError => userViewmodel.serverError;

  @computed
  UserEntity? get user => userViewmodel.user;

  Future<void> details() async {
    await userViewmodel.details();
  }

  Future<void> updatePlayerId(UpdatePlayerIdParam param) async {
    await userViewmodel.updatePlayerId(param);
  }
}
