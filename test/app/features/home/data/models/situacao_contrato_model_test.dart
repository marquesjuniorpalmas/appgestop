import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/situacao_contrato_model.dart';
import 'package:gestop/app/features/home/domain/entities/situacao_contrato_entity.dart';

void main() {
  group('SituacaoContratoModel', () {
    const tSituacaoContratoModel = SituacaoContratoModel(
      id: 1,
      nome: 'Ativo',
    );

    final tSituacaoContratoJson = <String, dynamic>{
      'id': 1,
      'nome': 'Ativo',
    };

    test('deve ser uma subclasse de SituacaoContratoEntity', () {
      expect(tSituacaoContratoModel, isA<SituacaoContratoEntity>());
    });

    group('fromJson', () {
      test(
        'deve criar SituacaoContratoModel corretamente quando json for válido',
        () {
          final result = SituacaoContratoModel.fromJson(tSituacaoContratoJson);

          expect(result, isA<SituacaoContratoModel>());
          expect(result.id, 1);
          expect(result.nome, 'Ativo');
        },
      );

      test(
        'deve lançar TypeError quando id for de tipo inválido',
        () {
          final json = {
            'id': '1', 
            'nome': 'Ativo',
          };

          expect(
            () => SituacaoContratoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando nome for de tipo inválido',
        () {
          final json = {
            'id': 1,
            'nome': 123, 
          };

          expect(
            () => SituacaoContratoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando id for nulo',
        () {
          final json = {
            'id': null,
            'nome': 'Ativo',
          };

          expect(
            () => SituacaoContratoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando nome for nulo',
        () {
          final json = {
            'id': 1,
            'nome': null,
          };

          expect(
            () => SituacaoContratoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });

    group('toJson', () {
      test(
        'deve converter SituacaoContratoModel para Map<String, dynamic> corretamente',
        () {
          final result = tSituacaoContratoModel.toJson();

          expect(result, isA<Map<String, dynamic>>());
          expect(result, tSituacaoContratoJson);
        },
      );

      test(
        'deve conter todas as chaves esperadas no JSON gerado',
        () {
          final result = tSituacaoContratoModel.toJson();

          expect(
            result.keys,
            containsAll(['id', 'nome']),
          );
        },
      );
    });
  });
}