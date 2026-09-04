// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:mobx/mobx.dart';

import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/features/home/domain/entities/user_entity.dart';
import 'package:gestop/app/features/home/domain/params/user/update_player_id_param.dart';
import 'package:gestop/app/features/home/domain/repository/user_repository.dart';

part 'user_viewmodel.g.dart';

class UserViewmodel = UserViewmodelBase with _$UserViewmodel;

abstract class UserViewmodelBase with Store {
  final ResultMessageService resultMessageService;
  final UserRepository userRepository;

  UserViewmodelBase({
    required this.resultMessageService,
    required this.userRepository,
  });

  @observable
  UserEntity? user;

  @observable
  bool isLoading = false;

  @observable
  bool serverError = false;

  @action
  Future<void> details() async {
    isLoading = true;

    final result = await userRepository.getUser();

    result.fold(
      (success) {
        serverError = false;
        user = success;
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
  Future<void> updatePlayerId(UpdatePlayerIdParam param) async {
    isLoading = true;

    final result = await userRepository.updatePlayerId(param);

    result.fold(
      (success) {
        serverError = false;
        user = success;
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
  void clean() {
    user = null;
  }
}
