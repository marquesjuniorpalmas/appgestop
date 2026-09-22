import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/models/bancario_model.dart';
import 'package:gestop/app/features/home/domain/entities/bancario_entity.dart';

void main() {
  group('BancarioModel', () {
    final tBancarioModelJson = {
      'id': 1,
      'pessoa_id': 10646,
      'beneficiario': 'João Silva',
      'iban': 'PT50000000000000000000000',
      'mbway': '912345678',
    };

    const tBancarioModel = BancarioModel(
      id: 1,
      pessoaId: 10646,
      beneficiario: 'João Silva',
      iban: 'PT50000000000000000000000',
      mbway: '912345678',
    );

    test('deve ser uma subclasse de BancarioEntity', () {
      expect(tBancarioModel, isA<BancarioEntity>());
    });

    group('fromJson', () {
      test(
        'deve criar BancarioModel corretamente quando todos os campos estiverem preenchidos',
        () {
          final result = BancarioModel.fromJson(tBancarioModelJson);

          expect(result, isA<BancarioModel>());
          expect(result.id, 1);
          expect(result.pessoaId, 10646);
          expect(result.beneficiario, 'João Silva');
          expect(result.iban, 'PT50000000000000000000000');
          expect(result.mbway, '912345678');
        },
      );

      test(
        'deve aplicar TextConstant.unavailable quando os campos opcionais de texto forem nulos no json',
        () {
          final json = {
            'id': 1,
            'pessoa_id': 10646,
            'beneficiario': null,
            'iban': null,
            'mbway': null,
          };

          final result = BancarioModel.fromJson(json);

          expect(result.id, 1);
          expect(result.pessoaId, 10646);
          expect(result.beneficiario, TextConstant.unavailable);
          expect(result.iban, TextConstant.unavailable);
          expect(result.mbway, TextConstant.unavailable);
        },
      );

      test(
        'deve aplicar TextConstant.unavailable quando os campos opcionais de texto estiverem ausentes no json',
        () {
          final json = {
            'id': 1,
            'pessoa_id': 10646,
          };

          final result = BancarioModel.fromJson(json);

          expect(result.id, 1);
          expect(result.pessoaId, 10646);
          expect(result.beneficiario, TextConstant.unavailable);
          expect(result.iban, TextConstant.unavailable);
          expect(result.mbway, TextConstant.unavailable);
        },
      );

      test('deve lançar TypeError quando id for String', () {
        final json = {
          'id': '1',
          'pessoa_id': 10646,
        };

        expect(
          () => BancarioModel.fromJson(json),
          throwsA(isA<TypeError>()),
        );
      });

      test('deve lançar TypeError quando pessoa_id for String', () {
        final json = {
          'id': 1,
          'pessoa_id': '10646',
        };

        expect(
          () => BancarioModel.fromJson(json),
          throwsA(isA<TypeError>()),
        );
      });

      test('deve lançar TypeError quando beneficiario não for String', () {
        final json = {
          'id': 1,
          'pessoa_id': 10646,
          'beneficiario': 123,
        };

        expect(
          () => BancarioModel.fromJson(json),
          throwsA(isA<TypeError>()),
        );
      });
    });

    group('toJson', () {
      test(
        'deve converter BancarioModel para Map<String, dynamic> corretamente',
        () {
          final result = tBancarioModel.toJson();

          expect(result, isA<Map<String, dynamic>>());
          expect(result, tBancarioModelJson);
        },
      );

      test(
        'deve conter todas as chaves esperadas no JSON gerado',
        () {
          final result = tBancarioModel.toJson();

          expect(
            result.keys,
            containsAll([
              'id',
              'pessoa_id',
              'beneficiario',
              'iban',
              'mbway',
            ]),
          );
        },
      );
    });
  });
}