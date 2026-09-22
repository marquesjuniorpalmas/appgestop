import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/carro_model.dart';
import 'package:gestop/app/features/home/domain/entities/carro_entity.dart';

void main() {
  group('CarroModel', () {
    const tCarroModel = CarroModel(
      cartaVerde: 'app/output/2/carro/carta_verde.pdf',
    );

    const tCarroModelJson = {
      'carta_verde': 'app/output/2/carro/carta_verde.pdf',
    };

    test('deve ser uma subclasse de CarroEntity', () {
      expect(tCarroModel, isA<CarroEntity>());
    });

    group('fromJson', () {
      test(
        'deve criar CarroModel corretamente quando carta_verde for válida',
        () {
          final result = CarroModel.fromJson(tCarroModelJson);

          expect(result, isA<CarroModel>());
          expect(result.cartaVerde, 'app/output/2/carro/carta_verde.pdf');
        },
      );

      test(
        'deve criar CarroModel corretamente quando carta_verde for nula',
        () {
          final json = {
            'carta_verde': null,
          };

          final result = CarroModel.fromJson(json);

          expect(result, isA<CarroModel>());
          expect(result.cartaVerde, isNull);
        },
      );

      test(
        'deve criar CarroModel corretamente quando o JSON estiver totalmente vazio',
        () {
          final Map<String, dynamic> emptyJson = {};

          final result = CarroModel.fromJson(emptyJson);

          expect(result, isA<CarroModel>());
          expect(result.cartaVerde, isNull);
        },
      );

      test(
        'deve lançar TypeError quando carta_verde não for String',
        () {
          final json = {
            'carta_verde': 12345, // Esperado String?
          };

          expect(
            () => CarroModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });

    group('toJson', () {
      test(
        'deve converter CarroModel com cartaVerde preenchido para Map<String, dynamic>',
        () {
          final result = tCarroModel.toJson();

          expect(result, isA<Map<String, dynamic>>());
          expect(result, tCarroModelJson);
        },
      );

      test(
        'deve converter CarroModel com cartaVerde nulo para Map com valor nulo',
        () {
          const emptyModel = CarroModel(cartaVerde: null);

          final result = emptyModel.toJson();

          expect(result, isA<Map<String, dynamic>>());
          expect(result, {
            'carta_verde': null,
          });
        },
      );

      test('deve conter a chave esperada no JSON gerado', () {
        final result = tCarroModel.toJson();

        expect(result.keys, containsAll(['carta_verde']));
      });
    });
  });
}