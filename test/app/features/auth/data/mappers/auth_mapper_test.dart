import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';
import 'package:gestop/app/features/auth/data/mappers/auth_mapper.dart';
import 'package:gestop/app/features/auth/domain/params/auth_login_param.dart';
import 'package:gestop/app/features/auth/domain/params/auth_token_param.dart';

void main() {
  group('AuthLoginParamMapper', () {
    test('deve converter AuthLoginParam para Map', () {
      final param = AuthLoginParam(
        email: EmailValueObject('user@example.com'),
        password: '123456',
      );

      expect(param.toMap(), {'email': 'user@example.com', 'password': '123456'});
    });

    test('deve preservar letras maiúsculas do email', () {
      final param = AuthLoginParam(
        email: EmailValueObject('User@Example.COM'),
        password: '123456',
      );

      expect(param.toMap(), {'email': 'User@Example.COM', 'password': '123456'});
    });

    test('deve preservar senha vazia', () {
      final param = AuthLoginParam(
        email: EmailValueObject('user@example.com'),
        password: '',
      );

      expect(param.toMap(), {'email': 'user@example.com', 'password': ''});
    });

    test('deve retornar Map<String, dynamic>', () {
      final param = AuthLoginParam(
        email: EmailValueObject('user@example.com'),
        password: '123456',
      );

      final result = param.toMap();

      expect(result, isA<Map<String, dynamic>>());
    });
  });

  group('AuthTokenParamMapper', () {
    test('deve converter AuthTokenParam para Map', () {
      final param = AuthTokenParam(token: 'abc123');

      expect(param.toMap(), {'token': 'abc123'});
    });
  });
}
