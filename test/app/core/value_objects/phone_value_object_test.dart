import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/value_objects/phone_value_object.dart';

void main() {
  group("PhoneValueObject", () {
    group("Telefones válidos", () {
      test("Deve aceitar telefone brasileiro", () {
        expect(() => PhoneValueObject("+5584992017118"), returnsNormally);
      });

      test("Deve aceitar telefone de Portugal", () {
        expect(() => PhoneValueObject("+351917086042"), returnsNormally);
      });

      test("Deve aceitar telefone dos EUA", () {
        expect(() => PhoneValueObject("+15551234567"), returnsNormally);
      });

      test("Deve aceitar quantidade mínima de dígitos", () {
        expect(() => PhoneValueObject("+123456789"), returnsNormally);
      });

      test("Deve aceitar quantidade máxima de dígitos", () {
        expect(
          () => PhoneValueObject("+123456789012345"),
          returnsNormally,
        );
      });
    });

    group("Telefones inválidos - formato", () {
      test("Deve rejeitar telefone sem +", () {
        expect(
          () => PhoneValueObject("5584992017118"),
          throwsException,
        );
      });

      test("Deve rejeitar telefone vazio", () {
        expect(
          () => PhoneValueObject(""),
          throwsException,
        );
      });

      test("Deve rejeitar telefone apenas com espaços", () {
        expect(
          () => PhoneValueObject("   "),
          throwsException,
        );
      });

      test("Deve rejeitar telefone contendo letras", () {
        expect(
          () => PhoneValueObject("+5584ABC17118"),
          throwsException,
        );
      });

      test("Deve rejeitar telefone contendo símbolos", () {
        expect(
          () => PhoneValueObject("+55(84)99201-7118"),
          throwsException,
        );
      });

      test("Deve rejeitar telefone contendo espaços", () {
        expect(
          () => PhoneValueObject("+55 84 99201 7118"),
          throwsException,
        );
      });
    });

    group("Telefones inválidos - quantidade de dígitos", () {
      test("Deve rejeitar telefone com poucos dígitos", () {
        expect(
          () => PhoneValueObject("+12345678"),
          throwsException,
        );
      });

      test("Deve rejeitar telefone com muitos dígitos", () {
        expect(
          () => PhoneValueObject("+1234567890123456"),
          throwsException,
        );
      });
    });

    group("Telefones inválidos - código do país", () {
      test("Deve rejeitar código do país iniciado por zero", () {
        expect(
          () => PhoneValueObject("+05584992017118"),
          throwsException,
        );
      });

      test("Deve rejeitar apenas o símbolo +", () {
        expect(
          () => PhoneValueObject("+"),
          throwsException,
        );
      });
    });

    group("Instância do PhoneValueObject", () {
      test("Deve retornar o valor armazenado", () {
        final phone = PhoneValueObject("+351917086042");

        expect(
          phone.value,
          equals("+351917086042"),
        );
      });

      test("Deve preservar exatamente o valor informado", () {
        final phone = PhoneValueObject("+5584992017118");

        expect(
          phone.value,
          equals("+5584992017118"),
        );
      });
    });
  });
}