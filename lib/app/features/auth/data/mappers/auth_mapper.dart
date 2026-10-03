import 'package:gestop/app/features/auth/domain/params/auth_login_param.dart';
import 'package:gestop/app/features/auth/domain/params/auth_register_param.dart';
import 'package:gestop/app/features/auth/domain/params/auth_token_param.dart';

extension AuthLoginParamMapper on AuthLoginParam {
  Map<String, dynamic> toMap() => {
    'email': email.value,
    'password': password,
    'system_unit_id': systemUnitId,
    'so': so,
  };
}

extension AuthTokenParamMapper on AuthTokenParam {
  Map<String, dynamic> toMap() => {'token': token};
}

extension AuthRegisterParamMapper on AuthRegisterParam {
  Map<String, dynamic> toMap() => {
    'name': name,
    'surname': surname,
    'email': email.value,
    'password': password.value,
    'telemovel': telemovel.value,
    'system_unit_id': systemUnitId,
  };
}
