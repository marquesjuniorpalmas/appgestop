import 'package:gestop/app/features/auth/domain/params/auth_login_param.dart';
import 'package:gestop/app/features/auth/domain/params/auth_token_param.dart';

extension AuthLoginParamMapper on AuthLoginParam {
  Map<String, dynamic> toMap() => {'email': email.value, 'password': password};
}
extension AuthTokenParamMapper on AuthTokenParam {
  Map<String, dynamic> toMap() => {'token': token};
}

