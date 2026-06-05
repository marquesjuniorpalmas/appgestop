import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/local/local_storage_service.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/utils/constants/local/local_storage_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/auth/domain/params/auth_login_param.dart';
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

  @action
  Future<void> login(AuthLoginParam data) async {
    isLoading = true;

    final result = await authRepository.login(data);

    result.fold(
      (success) async {
        serverError = false;
        token = success;

        await localStorageService.put(LocalStorageConstant.token, success);

        resultMessageService.showMessageSuccess(
          TextConstant.sucessLoggingAccountTitle,
          TextConstant.sucessLoggingAccountMessage,
        );
      },
      (failure) {
        serverError = true;
        resultMessageService.showMessageError(RestException.getErrorMessage(failure));
      },
    );

    isLoading = false;
  }

  @action
  Future<void> loadToken() async {
    final storedToken = await localStorageService.get(
      LocalStorageConstant.token,
    );
    token ??= storedToken?.trim().isEmpty == true ? null : storedToken;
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
      },
      (failure) {
        serverError = true;
        resultMessageService.showMessageError(RestException.getErrorMessage(failure));
      },
    );
    isLoading = false;
  }
}
