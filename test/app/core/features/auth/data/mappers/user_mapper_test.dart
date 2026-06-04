import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';
import 'package:gestop/app/features/auth/data/mappers/user_mapper.dart';
import 'package:gestop/app/features/auth/domain/params/user_login_param.dart';

void main() {
  group('UserLoginParamMapper', () {
    test('deve converter UserLoginParam para Map', () {
      final param = UserLoginParam(
        email: EmailValueObject('user@example.com'),
        password: '123456',
      );

      expect(param.toMap(), {
        'email': 'user@example.com',
        'password': '123456',
      });
    });

    test('deve preservar letras maiúsculas do email', () {
      final param = UserLoginParam(
        email: EmailValueObject('User@Example.COM'),
        password: '123456',
      );

      expect(param.toMap(), {
        'email': 'User@Example.COM',
        'password': '123456',
      });
    });

    test('deve preservar senha vazia', () {
      final param = UserLoginParam(
        email: EmailValueObject('user@example.com'),
        password: '',
      );

      expect(param.toMap(), {'email': 'user@example.com', 'password': ''});
    });

    test('deve retornar Map<String, dynamic>', () {
      final param = UserLoginParam(
        email: EmailValueObject('user@example.com'),
        password: '123456',
      );

      final result = param.toMap();

      expect(result, isA<Map<String, dynamic>>());
    });
  });
}
