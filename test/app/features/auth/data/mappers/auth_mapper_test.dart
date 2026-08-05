import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';
import 'package:gestop/app/core/value_objects/password_value_object.dart';
import 'package:gestop/app/core/value_objects/phone_value_object.dart';
import 'package:gestop/app/features/auth/data/mappers/auth_mapper.dart';
import 'package:gestop/app/features/auth/domain/params/auth_login_param.dart';
import 'package:gestop/app/features/auth/domain/params/auth_register_param.dart';
import 'package:gestop/app/features/auth/domain/params/auth_token_param.dart';

void main() {
  group('AuthLoginParamMapper', () {
    test('deve converter AuthLoginParam para Map', () {
      final param = AuthLoginParam(
        email: EmailValueObject('user@example.com'),
        password: '123456',
      );

      expect(param.toMap(), {
        'email': 'user@example.com',
        'password': '123456',
      });
    });

    test('deve preservar letras maiúsculas do email', () {
      final param = AuthLoginParam(
        email: EmailValueObject('User@Example.COM'),
        password: '123456',
      );

      expect(param.toMap(), {
        'email': 'User@Example.COM',
        'password': '123456',
      });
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

    test('deve retornar Map<String, dynamic>', () {
      final param = AuthTokenParam(token: 'abc123');

      expect(param.toMap(), isA<Map<String, dynamic>>());
    });
  });

  group('AuthRegisterParamMapper', () {
    test('deve converter AuthRegisterParam para Map com telemovel preenchido', () {
      final param = AuthRegisterParam(
        name: 'Lázaro',
        surname: 'Alexandre',
        email: EmailValueObject('user@example.com'),
        password: PasswordValueObject('123456'),
        telemovel: PhoneValueObject('+5584992017118'),
      );

      expect(param.toMap(), {
        'name': 'Lázaro',
        'surname': 'Alexandre',
        'email': 'user@example.com',
        'password': '123456',
        'telemovel': '+5584992017118',
      });
    });

    test('deve converter AuthRegisterParam para Map com telemovel nulo (opcional)', () {
      final param = AuthRegisterParam(
        name: 'Lázaro',
        surname: 'Alexandre',
        email: EmailValueObject('user@example.com'),
        password: PasswordValueObject('123456'),
        telemovel: null,
      );

      expect(param.toMap(), {
        'name': 'Lázaro',
        'surname': 'Alexandre',
        'email': 'user@example.com',
        'password': '123456',
        'telemovel': null,
      });
    });

    test('deve preservar letras maiúsculas do email', () {
      final param = AuthRegisterParam(
        name: 'Lázaro',
        surname: 'Alexandre',
        email: EmailValueObject('User@Example.COM'),
        password: PasswordValueObject('123456'),
        telemovel: PhoneValueObject('+351917086042'),
      );

      expect(param.toMap(), {
        'name': 'Lázaro',
        'surname': 'Alexandre',
        'email': 'User@Example.COM',
        'password': '123456',
        'telemovel': '+351917086042',
      });
    });

    test('deve preservar caracteres especiais no nome', () {
      final param = AuthRegisterParam(
        name: 'José da Silva',
        surname: 'Alexandre',
        email: EmailValueObject('user@example.com'),
        password: PasswordValueObject('123456'),
        telemovel: PhoneValueObject('+5584992017118'),
      );

      expect(param.toMap(), {
        'name': 'José da Silva',
        'surname': 'Alexandre',
        'email': 'user@example.com',
        'password': '123456',
        'telemovel': '+5584992017118',
      });
    });

    test('deve retornar Map<String, dynamic>', () {
      final param = AuthRegisterParam(
        name: 'Lázaro',
        surname: 'Alexandre',
        email: EmailValueObject('user@example.com'),
        password: PasswordValueObject('123456'),
        telemovel: PhoneValueObject('+5584992017118'),
      );

      final result = param.toMap();

      expect(result, isA<Map<String, dynamic>>());
    });
  });
}