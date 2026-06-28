import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/value_objects/code_value_object.dart';

void main() {
  group("CodeValueObject", () {
    group("Códigos válidos", () {
      test("Deve aceitar código com 6 caracteres", () {
        expect(() => CodeValueObject("123456"), returnsNormally);
      });

      test("Deve aceitar código com mais de 6 caracteres", () {
        expect(() => CodeValueObject("123456789012345"), returnsNormally);
      });

      test("Deve aceitar apenas letras", () {
        expect(() => CodeValueObject("abcdef"), returnsNormally);
      });

      test("Deve aceitar letras e números", () {
        expect(() => CodeValueObject("abc123"), returnsNormally);
      });

      test("Deve aceitar caracteres especiais", () {
        expect(() => CodeValueObject("@#\$%&*"), returnsNormally);
      });
    });

    group("Códigos inválidos", () {
      test("Deve rejeitar código vazio", () {
        expect(() => CodeValueObject(""), throwsException);
      });

      test("Deve rejeitar código com menos de 6 caracteres", () {
        expect(() => CodeValueObject("12345"), throwsException);
      });

      test("Deve rejeitar código apenas com espaços", () {
        expect(() => CodeValueObject("      "), throwsException);
      });

      test("Deve rejeitar espaço no início", () {
        expect(() => CodeValueObject(" 123456"), throwsException);
      });

      test("Deve rejeitar espaço no final", () {
        expect(() => CodeValueObject("123456 "), throwsException);
      });

      test("Deve rejeitar espaço no meio", () {
        expect(() => CodeValueObject("123 456"), throwsException);
      });
    });

    group("Instância do CodeValueObject", () {
      test("Deve retornar o valor armazenado", () {
        final code = CodeValueObject("123456");
        expect(code.value, equals("123456"));
      });

      test("Deve preservar exatamente o valor informado", () {
        final code = CodeValueObject("AbC123");
        expect(code.value, equals("AbC123"));
      });
    });
  });
}
