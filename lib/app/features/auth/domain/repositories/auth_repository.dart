import 'package:gestop/app/features/auth/domain/params/auth_login_param.dart';
import 'package:gestop/app/features/auth/domain/params/auth_register_param.dart';
import 'package:gestop/app/features/auth/domain/params/auth_token_param.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class AuthRepository {
  AsyncResult<String> login(AuthLoginParam data);
  AsyncResult<Unit> logout();
  AsyncResult<bool> validatingToken(AuthTokenParam data);
  AsyncResult<Unit> register(AuthRegisterParam data);
  AsyncResult<Unit> deleteAccount();
}
