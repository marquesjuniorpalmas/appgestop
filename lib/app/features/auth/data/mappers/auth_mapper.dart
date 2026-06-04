import 'package:gestop/app/features/auth/domain/params/auth_login_param.dart';

extension AuthLoginParamMapper on AuthLoginParam {
  Map<String, dynamic> toMap() => {'email': email.value, 'senha': senha};
}
