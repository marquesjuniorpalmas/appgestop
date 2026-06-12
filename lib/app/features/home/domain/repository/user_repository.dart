import 'package:gestop/app/features/home/domain/entities/user_entity.dart';
import 'package:gestop/app/features/home/domain/params/user/update_player_id_param.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class UserRepository {
  AsyncResult<UserEntity> getUser();
  AsyncResult<UserEntity> updatePlayerId(UpdatePlayerIdParam param);
}