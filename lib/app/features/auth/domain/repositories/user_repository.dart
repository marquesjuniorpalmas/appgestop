import 'package:gestop/app/features/auth/domain/params/user_login_param.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class UserRepository {
  AsyncResult<String> login(UserLoginParam data);
  AsyncResult<Unit> logout();
}
