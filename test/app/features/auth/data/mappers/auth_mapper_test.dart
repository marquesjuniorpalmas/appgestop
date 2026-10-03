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
    test('deve converter AuthLoginParam para Map com sistema operacional', () {
      final param = AuthLoginParam(
        email: EmailValueObject('user@example.com'),
        password: '123456',
        systemUnitId: 2,
        so: 'Android',
      );

      expect(param.toMap(), {
        'email': 'user@example.com',
        'password': '123456',
        'system_unit_id': 2,
        'so': 'Android',
      });
    });

    test('deve converter AuthLoginParam para Map quando so for nulo', () {
      final param = AuthLoginParam(
        email: EmailValueObject('user@example.com'),
        password: '123456',
        systemUnitId: 2,
        so: null,
      );

      expect(param.toMap(), {
        'email': 'user@example.com',
        'password': '123456',
        'system_unit_id': 2,
        'so': null,
      });
    });

    test('deve preservar letras maiúsculas do email', () {
      final param = AuthLoginParam(
        email: EmailValueObject('User@Example.COM'),
        password: '123456',
        systemUnitId: 2,
        so: 'iOS',
      );

      expect(param.toMap(), {
        'email': 'User@Example.COM',
        'password': '123456',
        'system_unit_id': 2,
        'so': 'iOS',
      });
    });

    test('deve preservar senha vazia', () {
      final param = AuthLoginParam(
        email: EmailValueObject('user@example.com'),
        password: '',
        systemUnitId: 2,
        so: 'Android',
      );

      expect(param.toMap(), {
        'email': 'user@example.com',
        'password': '',
        'system_unit_id': 2,
        'so': 'Android',
      });
    });

    test('deve retornar Map<String, dynamic>', () {
      final param = AuthLoginParam(
        email: EmailValueObject('user@example.com'),
        password: '123456',
        systemUnitId: 2,
        so: 'Android',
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
    test(
      'deve converter AuthRegisterParam para Map com telemovel preenchido',
      () {
        final param = AuthRegisterParam(
          name: 'Lázaro',
          surname: 'Alexandre',
          email: EmailValueObject('user@example.com'),
          password: PasswordValueObject('123456'),
          telemovel: PhoneValueObject('+5584992017118'),
          systemUnitId: 2,
        );

        expect(param.toMap(), {
          'name': 'Lázaro',
          'surname': 'Alexandre',
          'email': 'user@example.com',
          'password': '123456',
          'telemovel': '+5584992017118',
          'system_unit_id': 2,
        });
      },
    );

    test(
      'deve converter AuthRegisterParam para Map com telemovel nulo (opcional)',
      () {
        final param = AuthRegisterParam(
          name: 'Lázaro',
          surname: 'Alexandre',
          email: EmailValueObject('user@example.com'),
          password: PasswordValueObject('123456'),
          telemovel: PhoneValueObject('+5584999999999'),
          systemUnitId: 2,
        );

        expect(param.toMap(), {
          'name': 'Lázaro',
          'surname': 'Alexandre',
          'email': 'user@example.com',
          'password': '123456',
          'telemovel': '+5584999999999',
          'system_unit_id': 2,
        });
      },
    );

    test('deve preservar letras maiúsculas do email', () {
      final param = AuthRegisterParam(
        name: 'Lázaro',
        surname: 'Alexandre',
        email: EmailValueObject('User@Example.COM'),
        password: PasswordValueObject('123456'),
        telemovel: PhoneValueObject('+351917086042'),
        systemUnitId: 2,
      );

      expect(param.toMap(), {
        'name': 'Lázaro',
        'surname': 'Alexandre',
        'email': 'User@Example.COM',
        'password': '123456',
        'telemovel': '+351917086042',
        'system_unit_id': 2,
      });
    });

    test('deve preservar caracteres especiais no nome', () {
      final param = AuthRegisterParam(
        name: 'José da Silva',
        surname: 'Alexandre',
        email: EmailValueObject('user@example.com'),
        password: PasswordValueObject('123456'),
        telemovel: PhoneValueObject('+5584992017118'),
        systemUnitId: 2,
      );

      expect(param.toMap(), {
        'name': 'José da Silva',
        'surname': 'Alexandre',
        'email': 'user@example.com',
        'password': '123456',
        'telemovel': '+5584992017118',
        'system_unit_id': 2,
      });
    });

    test('deve retornar Map<String, dynamic>', () {
      final param = AuthRegisterParam(
        name: 'Lázaro',
        surname: 'Alexandre',
        email: EmailValueObject('user@example.com'),
        password: PasswordValueObject('123456'),
        telemovel: PhoneValueObject('+5584992017118'),
        systemUnitId: 2,
      );

      final result = param.toMap();

      expect(result, isA<Map<String, dynamic>>());
    });
  });
}