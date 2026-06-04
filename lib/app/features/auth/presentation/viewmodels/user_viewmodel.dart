import 'package:gestop/app/core/errors/error_handler.dart';
import 'package:gestop/app/core/services/local/local_storage_service.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/utils/constants/local/local_storage_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/auth/domain/params/user_login_param.dart';
import 'package:gestop/app/features/auth/domain/repositories/user_repository.dart';
import 'package:mobx/mobx.dart';
part 'user_viewmodel.g.dart';

class UserViewmodel = UserViewmodelBase with _$UserViewmodel;

abstract class UserViewmodelBase with Store {
  final UserRepository userRepository;
  final LocalStorageService localStorageService;
  final ResultMessageService resultMessageService;

  UserViewmodelBase({
    required this.userRepository,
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
  Future<void> login(UserLoginParam data) async {
    isLoading = true;

    final result = await userRepository.login(data);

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
        resultMessageService.showMessageError(getErrorMessage(failure));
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
    final result = await userRepository.logout();
    result.fold(
      (success) async {
        await localStorageService.delete(LocalStorageConstant.token);
        serverError = false;
        token = null;
      },
      (failure) {
        serverError = true;
        resultMessageService.showMessageError(getErrorMessage(failure));
      },
    );
    isLoading = false;
  }
}
