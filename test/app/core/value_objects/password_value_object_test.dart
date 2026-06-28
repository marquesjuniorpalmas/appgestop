import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/value_objects/password_value_object.dart';

void main() {
  group("PasswordValueObject", () {
    group("Senhas válidas", () {
      test("Deve aceitar senha com 6 caracteres", () {
        expect(() => PasswordValueObject("123456"), returnsNormally);
      });

      test("Deve aceitar senha com mais de 6 caracteres", () {
        expect(
          () => PasswordValueObject("123456789012345"),
          returnsNormally,
        );
      });

      test("Deve aceitar apenas letras", () {
        expect(() => PasswordValueObject("abcdef"), returnsNormally);
      });

      test("Deve aceitar letras e números", () {
        expect(() => PasswordValueObject("abc123"), returnsNormally);
      });

      test("Deve aceitar caracteres especiais", () {
        expect(() => PasswordValueObject("@#\$%&*"), returnsNormally);
      });
    });

    group("Senhas inválidas", () {
      test("Deve rejeitar senha vazia", () {
        expect(() => PasswordValueObject(""), throwsException);
      });

      test("Deve rejeitar senha com menos de 6 caracteres", () {
        expect(() => PasswordValueObject("12345"), throwsException);
      });

      test("Deve rejeitar senha apenas com espaços", () {
        expect(() => PasswordValueObject("      "), throwsException);
      });

      test("Deve rejeitar espaço no início", () {
        expect(() => PasswordValueObject(" 123456"), throwsException);
      });

      test("Deve rejeitar espaço no final", () {
        expect(() => PasswordValueObject("123456 "), throwsException);
      });

      test("Deve rejeitar espaço no meio", () {
        expect(() => PasswordValueObject("123 456"), throwsException);
      });
    });

    group("Instância do PasswordValueObject", () {
      test("Deve retornar o valor armazenado", () {
        final password = PasswordValueObject("123456");
        expect(password.value, equals("123456"));
      });

      test("Deve preservar exatamente o valor informado", () {
        final password = PasswordValueObject("AbC123");
        expect(password.value, equals("AbC123"));
      });
    });
  });
}