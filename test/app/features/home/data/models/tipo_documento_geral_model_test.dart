import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/tipo_documento_geral_model.dart';
import 'package:gestop/app/features/home/domain/entities/tipo_documento_geral_entity.dart';

void main() {
  group('TipoDocumentoGeralModel', () {
    final tTipoDocumentoGeralModelJson = {
      'total': 10,
      'sent': 4,
      'validated': 3,
      'under_review': 1,
      'expired': 1,
      'pending': 1,
      'person_type': 1, 
    };

    const tTipoDocumentoGeralModel = TipoDocumentoGeralModel(
      total: 10,
      sent: 4,
      validated: 3,
      underReview: 1,
      expired: 1,
      pending: 1,
      personType: 1, 
    );

    test('deve ser uma subclasse de TipoDocumentoGeralEntity', () {
      expect(tTipoDocumentoGeralModel, isA<TipoDocumentoGeralEntity>());
    });

    group('fromJson', () {
      test(
        'deve criar TipoDocumentoGeralModel corretamente quando todos os campos forem válidos',
        () {
          final result = TipoDocumentoGeralModel.fromJson(tTipoDocumentoGeralModelJson);

          expect(result, isA<TipoDocumentoGeralModel>());
          expect(result.total, 10);
          expect(result.sent, 4);
          expect(result.validated, 3);
          expect(result.underReview, 1);
          expect(result.expired, 1);
          expect(result.pending, 1);
          expect(result.personType, 1); 
        },
      );

      test(
        'deve lançar TypeError quando o campo total for String',
        () {
          final json = {
            'total': '10', 
            'sent': 4,
            'validated': 3,
            'under_review': 1,
            'expired': 1,
            'pending': 1,
            'person_type': 1,
          };

          expect(
            () => TipoDocumentoGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando o campo under_review for String',
        () {
          final json = {
            'total': 10,
            'sent': 4,
            'validated': 3,
            'under_review': '1',
            'expired': 1,
            'pending': 1,
            'person_type': 1,
          };

          expect(
            () => TipoDocumentoGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando o campo person_type for String',
        () {
          final json = {
            'total': 10,
            'sent': 4,
            'validated': 3,
            'under_review': 1,
            'expired': 1,
            'pending': 1,
            'person_type': '1', 
          };

          expect(
            () => TipoDocumentoGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });

    group('toJson', () {
      test(
        'deve converter TipoDocumentoGeralModel para Map<String, dynamic> corretamente',
        () {
          final result = tTipoDocumentoGeralModel.toJson();

          expect(result, isA<Map<String, dynamic>>());
          expect(result, tTipoDocumentoGeralModelJson);
        },
      );

      test(
        'deve conter todas as chaves esperadas no JSON gerado',
        () {
          final result = tTipoDocumentoGeralModel.toJson();

          expect(
            result.keys,
            containsAll([
              'total',
              'sent',
              'validated',
              'under_review',
              'expired',
              'pending',
              'person_type',
            ]),
          );
        },
      );
    });
  });
}