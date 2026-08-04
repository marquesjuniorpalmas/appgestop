// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/features/auth/domain/params/auth_login_param.dart';
import 'package:gestop/app/features/auth/domain/params/auth_register_param.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/features/auth/presentation/viewmodels/auth/auth_viewmodel.dart';

part 'auth_controller.g.dart';

class AuthController = AuthControllerBase with _$AuthController;

abstract class AuthControllerBase with Store {
  final AuthViewmodel authViewmodel;
  AuthControllerBase({required this.authViewmodel});

  @computed
  bool get isTokenValid => authViewmodel.token != null;

  @computed
  bool get isLoading => authViewmodel.isLoading;

  @computed
  bool get isServerError => authViewmodel.serverError;

  Future<void> login(AuthLoginParam params) async {
    await authViewmodel.login(params);
  }

  Future<void> load() async {
    await authViewmodel.loadToken();
  }

  Future<void> logout() async {
    await authViewmodel.logout();
  }

  Future<void> register(AuthRegisterParam params) async {
    await authViewmodel.register(params);
  }

   Future<void> deleteAccount() async {
    await authViewmodel.deleteAccount();
  }
}
