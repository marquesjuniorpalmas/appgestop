import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/carro_imagem_model.dart';
import 'package:gestop/app/features/home/domain/entities/carro_imagem_entity.dart';

void main() {
  group('CarroImagemModel', () {
    final tCarroImagemModelJson = {
      'id': 1,
      'imagem': 'https://exemplo.com/imagens/carro.jpg',
    };

    const tCarroImagemModel = CarroImagemModel(
      id: 1,
      imagem: 'https://exemplo.com/imagens/carro.jpg',
    );

    test('deve ser uma subclasse de CarroImagemEntity', () {
      expect(tCarroImagemModel, isA<CarroImagemEntity>());
    });

    group('fromJson', () {
      test(
        'deve retornar um CarroImagemModel válido quando o JSON estiver totalmente correto',
        () {
          final result = CarroImagemModel.fromJson(tCarroImagemModelJson);

          expect(result, isA<CarroImagemModel>());
          expect(result.id, 1);
          expect(result.imagem, 'https://exemplo.com/imagens/carro.jpg');
        },
      );

      test(
        'deve lançar TypeError quando algum campo obrigatório do JSON estiver ausente ou null',
        () {
          final Map<String, dynamic> invalidJson = {
            'id': null,
            'imagem': 'https://exemplo.com/imagens/carro.jpg',
          };

          expect(
            () => CarroImagemModel.fromJson(invalidJson),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando algum tipo de dado no JSON estiver incorreto',
        () {
          final Map<String, dynamic> wrongTypeJson = {
            'id': '1',
            'imagem': 'https://exemplo.com/imagens/carro.jpg',
          };

          expect(
            () => CarroImagemModel.fromJson(wrongTypeJson),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });

    group('toJson', () {
      test('deve retornar um Map<String, dynamic> com os dados corretos', () {
        final result = tCarroImagemModel.toJson();

        expect(result, isA<Map<String, dynamic>>());
        expect(result, tCarroImagemModelJson);
      });

      test('deve conter todas as chaves e tipos esperados no Map retornado', () {
        final result = tCarroImagemModel.toJson();

        expect(
          result.keys,
          containsAll([
            'id',
            'imagem',
          ]),
        );
        expect(result['id'], isA<int>());
        expect(result['imagem'], isA<String>());
      });
    });
  });
}