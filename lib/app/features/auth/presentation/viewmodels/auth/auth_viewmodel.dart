import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/local/local_storage_service.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/utils/constants/local/local_storage_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/auth/domain/params/auth_login_param.dart';
import 'package:gestop/app/features/auth/domain/params/auth_register_param.dart';
import 'package:gestop/app/features/auth/domain/params/auth_token_param.dart';
import 'package:gestop/app/features/auth/domain/repositories/auth_repository.dart';

import 'package:mobx/mobx.dart';
part 'auth_viewmodel.g.dart';

class AuthViewmodel = AuthViewmodelBase with _$AuthViewmodel;

abstract class AuthViewmodelBase with Store {
  final AuthRepository authRepository;
  final LocalStorageService localStorageService;
  final ResultMessageService resultMessageService;

  AuthViewmodelBase({
    required this.authRepository,
    required this.localStorageService,
    required this.resultMessageService,
  });

  @observable
  String? token;

  @observable
  bool isLoading = false;

  @observable
  bool serverError = false;

  bool hasTokenBeenValidated = false;

  @action
  Future<void> login(AuthLoginParam data) async {
    isLoading = true;

    final result = await authRepository.login(data);

    result.fold(
      (success) async {
        serverError = false;
        token = success;
        hasTokenBeenValidated = true;

        await localStorageService.put(LocalStorageConstant.token, success);

        resultMessageService.showMessageSuccess(
          TextConstant.sucessLoggingAccountTitle,
          TextConstant.sucessLoggingAccountMessage,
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
  Future<void> loadToken() async {
    if (hasTokenBeenValidated) {
      return;
    }

    isLoading = true;

    final storedToken = await localStorageService.get(
      LocalStorageConstant.token,
    );

    final cleanedToken = storedToken?.trim();
    token = (cleanedToken == null || cleanedToken.isEmpty)
        ? null
        : cleanedToken;

    if (token != null) {
      final result = await authRepository.validatingToken(
        AuthTokenParam(token: token!),
      );

      result.fold(
        (success) async {
          serverError = false;

          if (success != true) {
            await localStorageService.delete(LocalStorageConstant.token);
            token = null;
          }
        },
        (failure) {
          serverError = true;
        },
      );
    }

    hasTokenBeenValidated = true;
    isLoading = false;
  }

  @action
  Future<void> logout() async {
    isLoading = true;
    final result = await authRepository.logout();
    result.fold(
      (success) async {
        await localStorageService.delete(LocalStorageConstant.token);
        serverError = false;
        token = null;
        hasTokenBeenValidated = false;
      },
      (failure) async {
        serverError = true;
        await localStorageService.delete(LocalStorageConstant.token);
        serverError = false;
        token = null;
        hasTokenBeenValidated = false;
      },
    );
    isLoading = false;
  }

  @action
  Future<void> register(AuthRegisterParam data) async {
    isLoading = true;

    final result = await authRepository.register(data);

    result.fold(
      (success) async {
        serverError = false;
        resultMessageService.showMessageSuccess(
          TextConstant.sucessRegisterAccountTitle,
          TextConstant.sucessRegisterAccountMessage,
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
  Future<void> deleteAccount() async {
    isLoading = true;
    final result = await authRepository.deleteAccount();
    result.fold(
      (success) async {
        await localStorageService.delete(LocalStorageConstant.token);
        serverError = false;
        token = null;
        hasTokenBeenValidated = false;
        resultMessageService.showMessageSuccess(
          TextConstant.sucessDeleteAccountTitle,
          TextConstant.sucessDeleteAccountMessage,
        );
      },
      (failure) async {
        serverError = true;
        resultMessageService.showMessageError(
          RestException.getErrorMessage(failure),
        );
      },
    );
    isLoading = false;
  }
}
