// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/features/auth/domain/params/user_login_param.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/features/auth/presentation/viewmodels/user_viewmodel.dart';

part 'auth_controller.g.dart';

class AuthController = AuthControllerBase with _$AuthController;

abstract class AuthControllerBase with Store {
  final UserViewmodel userViewmodel;
  AuthControllerBase({required this.userViewmodel});

  @computed
  bool get isTokenValid => userViewmodel.token != null;

  @computed
  bool get isLoading => userViewmodel.isLoading;

  @computed
  bool get isServerError => userViewmodel.serverError;

  Future<void> login(UserLoginParam params) async {
    await userViewmodel.login(params);
  }

  Future<void> load() async {
    await userViewmodel.loadToken();
  }

  Future<void> logout() async {
    await userViewmodel.logout();
  }
}
