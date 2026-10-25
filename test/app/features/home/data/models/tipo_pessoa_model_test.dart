import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/tipo_pessoa_model.dart';
import 'package:gestop/app/features/home/domain/entities/tipo_pessoa_entity.dart';

void main() {
  group('TipoPessoaModel', () {
    final tTipoPessoaModelJson = {
      'id': 1,
      'nome': 'Pessoa Física',
    };

    const tTipoPessoaModel = TipoPessoaModel(
      id: 1,
      nome: 'Pessoa Física',
    );

    test('deve ser uma subclasse de TipoPessoaEntity', () {
      expect(tTipoPessoaModel, isA<TipoPessoaEntity>());
    });

    group('fromJson', () {
      test(
        'deve criar TipoPessoaModel corretamente quando todos os campos forem válidos',
        () {
          final result = TipoPessoaModel.fromJson(tTipoPessoaModelJson);

          expect(result, isA<TipoPessoaModel>());
          expect(result.id, 1);
          expect(result.nome, 'Pessoa Física');
        },
      );

      test(
        'deve lançar TypeError quando o campo id for String',
        () {
          final json = {
            'id': '1',
            'nome': 'Pessoa Física',
          };

          expect(
            () => TipoPessoaModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando o campo nome for int',
        () {
          final json = {
            'id': 1,
            'nome': 123, 
          };

          expect(
            () => TipoPessoaModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });

    group('toJson', () {
      test(
        'deve converter TipoPessoaModel para Map<String, dynamic> corretamente',
        () {
          final result = tTipoPessoaModel.toJson();

          expect(result, isA<Map<String, dynamic>>());
          expect(result, tTipoPessoaModelJson);
        },
      );

      test(
        'deve conter todas as chaves esperadas no JSON gerado',
        () {
          final result = tTipoPessoaModel.toJson();

          expect(
            result.keys,
            containsAll([
              'id',
              'nome',
            ]),
          );
        },
      );
    });
  });
}