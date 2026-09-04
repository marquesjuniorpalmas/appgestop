import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/extrato_acerto_model.dart'; // Ajuste o import do model conforme a estrutura do projeto
import 'package:gestop/app/features/home/domain/entities/extrato_acerto_entity.dart';

void main() {
  group('ExtratoAcertoModel', () {
    final tExtratoAcertoModelJson = {
      'id': 1,
      'dataacerto': '2026-09-04',
      'codigo': 102030,
      'situacao': 'Aprovado',
      'situacao_id': 2,
    };

    const tExtratoAcertoModel = ExtratoAcertoModel(
      id: 1,
      dataacerto: '2026-09-04',
      codigo: 102030,
      situacao: 'Aprovado',
      situacaoId: 2,
    );

    test('deve ser uma subclasse de ExtratoAcertoEntity', () {
      expect(tExtratoAcertoModel, isA<ExtratoAcertoEntity>());
    });

    group('fromJson', () {
      test(
        'deve retornar um ExtratoAcertoModel válido quando o JSON estiver totalmente correto',
        () {
          final result = ExtratoAcertoModel.fromJson(tExtratoAcertoModelJson);

          expect(result, isA<ExtratoAcertoModel>());
          expect(result.id, 1);
          expect(result.dataacerto, '2026-09-04');
          expect(result.codigo, 102030);
          expect(result.situacao, 'Aprovado');
          expect(result.situacaoId, 2);
        },
      );

      test(
        'deve lançar TypeError quando algum campo obrigatório do JSON estiver ausente ou null',
        () {
          final Map<String, dynamic> invalidJson = {
            'id': null,
            'dataacerto': '2026-09-04',
            'codigo': 102030,
            'situacao': 'Aprovado',
            'situacao_id': 2,
          };

          expect(
            () => ExtratoAcertoModel.fromJson(invalidJson),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando algum tipo de dado no JSON estiver incorreto',
        () {
          final Map<String, dynamic> wrongTypeJson = {
            'id': '1', 
            'dataacerto': '2026-09-04',
            'codigo': 102030,
            'situacao': 'Aprovado',
            'situacao_id': 2,
          };

          expect(
            () => ExtratoAcertoModel.fromJson(wrongTypeJson),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });

    group('toJson', () {
      test('deve retornar um Map<String, dynamic> com os dados corretos', () {
        final result = tExtratoAcertoModel.toJson();

        expect(result, isA<Map<String, dynamic>>());
        expect(result, tExtratoAcertoModelJson);
      });

      test('deve conter todas as chaves e tipos esperados no Map retornado', () {
        final result = tExtratoAcertoModel.toJson();

        expect(
          result.keys,
          containsAll([
            'id',
            'dataacerto',
            'codigo',
            'situacao',
            'situacao_id',
          ]),
        );
        expect(result['id'], isA<int>());
        expect(result['dataacerto'], isA<String>());
        expect(result['codigo'], isA<int>());
        expect(result['situacao'], isA<String>());
        expect(result['situacao_id'], isA<int>());
      });
    });
  });
}