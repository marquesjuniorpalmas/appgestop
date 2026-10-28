import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/carro_categoria_model.dart';
import 'package:gestop/app/features/home/domain/entities/carro_categoria_entity.dart';

void main() {
  group('CarroCategoriaModel', () {
    final tCarroCategoriaModelJson = {
      'id': 1,
      'nome': 'SUV',
    };

    const tCarroCategoriaModel = CarroCategoriaModel(
      id: 1,
      nome: 'SUV',
    );

    test('deve ser uma subclasse de CarroCategoriaEntity', () {
      expect(tCarroCategoriaModel, isA<CarroCategoriaEntity>());
    });

    group('fromJson', () {
      test(
        'deve retornar um CarroCategoriaModel válido quando o JSON estiver totalmente correto',
        () {
          final result = CarroCategoriaModel.fromJson(tCarroCategoriaModelJson);

          expect(result, isA<CarroCategoriaModel>());
          expect(result.id, 1);
          expect(result.nome, 'SUV');
        },
      );

      test(
        'deve lançar TypeError quando algum campo obrigatório do JSON estiver ausente ou null',
        () {
          final Map<String, dynamic> invalidJson = {
            'id': null,
            'nome': 'SUV',
          };

          expect(
            () => CarroCategoriaModel.fromJson(invalidJson),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando algum tipo de dado no JSON estiver incorreto',
        () {
          final Map<String, dynamic> wrongTypeJson = {
            'id': '1', 
            'nome': 'SUV',
          };

          expect(
            () => CarroCategoriaModel.fromJson(wrongTypeJson),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });

    group('toJson', () {
      test('deve retornar um Map<String, dynamic> com os dados corretos', () {
        final result = tCarroCategoriaModel.toJson();

        expect(result, isA<Map<String, dynamic>>());
        expect(result, tCarroCategoriaModelJson);
      });

      test('deve conter todas as chaves e tipos esperados no Map retornado', () {
        final result = tCarroCategoriaModel.toJson();

        expect(
          result.keys,
          containsAll([
            'id',
            'nome',
          ]),
        );
        expect(result['id'], isA<int>());
        expect(result['nome'], isA<String>());
      });
    });
  });
}