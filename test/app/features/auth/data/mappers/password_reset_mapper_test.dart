import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/value_objects/code_value_object.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';
import 'package:gestop/app/core/value_objects/password_value_object.dart';
import 'package:gestop/app/features/auth/data/mappers/password_reset_mapper.dart';
import 'package:gestop/app/features/auth/domain/params/forgot_password_param.dart';
import 'package:gestop/app/features/auth/domain/params/reset_password_param.dart';
import 'package:gestop/app/features/auth/domain/params/verify_email_param.dart';

void main() {
  group('ForgotPasswordParamMapper', () {
    test('deve converter ForgotPasswordParam para Map', () {
      final param = ForgotPasswordParam(
        email: EmailValueObject('user@example.com'),
        systemUnitId: 2
      );

      expect(param.toMap(), {'email': 'user@example.com', 'system_unit_id': 2});
    });

    test('deve preservar letras maiúsculas do email', () {
      final param = ForgotPasswordParam(
        email: EmailValueObject('User@Example.COM'),
        systemUnitId: 2
      );

      expect(param.toMap(), {'email': 'User@Example.COM', 'system_unit_id': 2});
    });

    test('deve retornar Map<String, dynamic>', () {
      final param = ForgotPasswordParam(
        email: EmailValueObject('user@example.com'),
        systemUnitId: 2
      );

      final result = param.toMap();

      expect(result, isA<Map<String, dynamic>>());
    });
  });

  group('VerifyEmailParamMapper', () {
    test('deve converter VerifyEmailParam para Map', () {
      final param = VerifyEmailParam(
        email: EmailValueObject('user@example.com'),
        code: CodeValueObject('123456'),
        systemUnitId: 2
      );

      expect(param.toMap(), {
        'email': 'user@example.com',
        'code': '123456',
        'system_unit_id': 2
      });
    });

    test('deve preservar os valores informados', () {
      final param = VerifyEmailParam(
        email: EmailValueObject('User@Example.COM'),
        code: CodeValueObject('ABC123'),
        systemUnitId: 2
      );

      expect(param.toMap(), {
        'email': 'User@Example.COM',
        'code': 'ABC123',
        'system_unit_id': 2
      });
    });

    test('deve retornar Map<String, dynamic>', () {
      final param = VerifyEmailParam(
        email: EmailValueObject('user@example.com'),
        code: CodeValueObject('123456'),systemUnitId: 2
      );

      final result = param.toMap();

      expect(result, isA<Map<String, dynamic>>());
    });
  });

  group('ResetPasswordParamMapper', () {
    test('deve converter ResetPasswordParam para Map', () {
      final param = ResetPasswordParam(
        email: EmailValueObject('user@example.com'),
        code: CodeValueObject('123456'),
        password: PasswordValueObject('123456'),
        passwordConfirmation: PasswordValueObject('123456'),
        systemUnitId: 2
      );

      expect(param.toMap(), {
        'email': 'user@example.com',
        'code': '123456',
        'password': '123456',
        'password_confirmation': '123456',
        'system_unit_id': 2
      });
    });

    test('deve preservar exatamente os valores informados', () {
      final param = ResetPasswordParam(
        email: EmailValueObject('User@Example.COM'),
        code: CodeValueObject('ABC123'),
        password: PasswordValueObject('MinhaSenha123'),
        passwordConfirmation: PasswordValueObject('MinhaSenha123'),
        systemUnitId: 2
      );

      expect(param.toMap(), {
        'email': 'User@Example.COM',
        'code': 'ABC123',
        'password': 'MinhaSenha123',
        'password_confirmation': 'MinhaSenha123',
        'system_unit_id': 2
      });
    });

    test('deve retornar Map<String, dynamic>', () {
      final param = ResetPasswordParam(
        email: EmailValueObject('user@example.com'),
        code: CodeValueObject('123456'),
        password: PasswordValueObject('123456'),
        passwordConfirmation: PasswordValueObject('123456'),
        systemUnitId: 2
      );

      final result = param.toMap();

      expect(result, isA<Map<String, dynamic>>());
    });
  });
}