import 'package:gestop/app/features/auth/domain/params/user_login_param.dart';

extension UserLoginParamMapper on UserLoginParam {
  Map<String, dynamic> toMap() => {'email': email.value, 'password': password};
}
