import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/carro_carta_verde_model.dart';

void main() {
  group('CarroModel', () {
    const tCarroModel = CarroCartaVerdeModel(
      cartaVerde: 'app/output/2/carro/carta_verde.pdf',
    );

    const tCarroModelJson = {
      'carta_verde': 'app/output/2/carro/carta_verde.pdf',
    };

    test('deve ser uma subclasse de CarroEntity', () {
      expect(tCarroModel, isA<CarroCartaVerdeModel>());
    });

    group('fromJson', () {
      test(
        'deve criar CarroModel corretamente quando carta_verde for válida',
        () {
          final result = CarroCartaVerdeModel.fromJson(tCarroModelJson);

          expect(result, isA<CarroCartaVerdeModel>());
          expect(result.cartaVerde, 'app/output/2/carro/carta_verde.pdf');
        },
      );

      test(
        'deve criar CarroModel corretamente quando carta_verde for nula',
        () {
          final json = {
            'carta_verde': null,
          };

          final result = CarroCartaVerdeModel.fromJson(json);

          expect(result, isA<CarroCartaVerdeModel>());
          expect(result.cartaVerde, isNull);
        },
      );

      test(
        'deve criar CarroModel corretamente quando o JSON estiver totalmente vazio',
        () {
          final Map<String, dynamic> emptyJson = {};

          final result = CarroCartaVerdeModel.fromJson(emptyJson);

          expect(result, isA<CarroCartaVerdeModel>());
          expect(result.cartaVerde, isNull);
        },
      );

      test(
        'deve lançar TypeError quando carta_verde não for String',
        () {
          final json = {
            'carta_verde': 12345, 
          };

          expect(
            () => CarroCartaVerdeModel.fromJson(json),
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
          const emptyModel = CarroCartaVerdeModel(cartaVerde: null);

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