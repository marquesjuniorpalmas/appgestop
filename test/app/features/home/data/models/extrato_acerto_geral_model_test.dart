import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/extrato_acerto_geral_model.dart';
import 'package:gestop/app/features/home/data/models/extrato_acerto_model.dart';
import 'package:gestop/app/features/home/data/models/paginacao_model.dart';
import 'package:gestop/app/features/home/domain/entities/extrato_acerto_geral_entity.dart';

void main() {
  group('ExtratoAcertoGeralModel', () {
    final tExtratoAcertoJson = <String, dynamic>{
      'id': 1,
      'dataacerto': '2026-09-30',
      'codigo': 1001,
      'situacao': 'Aprovado',
      'situacao_id': 2,
    };

    final tPaginacaoJson = <String, dynamic>{
      'current_page': 1,
      'per_page': 10,
      'total_items': 50,
      'total_pages': 5,
    };

    final tExtratoAcertoModel = ExtratoAcertoModel.fromJson(tExtratoAcertoJson);
    final tPaginacaoModel = PaginacaoModel.fromJson(tPaginacaoJson);

    final tExtratoAcertoGeralModel = ExtratoAcertoGeralModel(
      data: [tExtratoAcertoModel],
      pagination: tPaginacaoModel,
    );

    test('deve ser uma subclasse de ExtratoAcertoGeralEntity', () {
      expect(tExtratoAcertoGeralModel, isA<ExtratoAcertoGeralEntity>());
    });

    group('fromJson', () {
      test(
        'deve criar ExtratoAcertoGeralModel corretamente com todos os campos válidos',
        () {
          final json = {
            'data': [tExtratoAcertoJson],
            'pagination': tPaginacaoJson,
          };

          final result = ExtratoAcertoGeralModel.fromJson(json);

          expect(result, isA<ExtratoAcertoGeralModel>());
          expect(result.data, isA<List<ExtratoAcertoModel>>());
          expect(result.data.length, 1);
          expect(result.data.first.id, 1);
          expect(result.data.first.dataacerto, '2026-09-30');
          expect(result.data.first.codigo, 1001);
          expect(result.data.first.situacao, 'Aprovado');
          expect(result.data.first.situacaoId, 2);
          expect(result.pagination, isA<PaginacaoModel>());
          expect(result.pagination?.currentPage, 1);
        },
      );

      test(
        'deve criar ExtratoAcertoGeralModel com lista vazia e pagination nula quando ambos forem null',
        () {
          final json = <String, dynamic>{
            'data': null,
            'pagination': null,
          };

          final result = ExtratoAcertoGeralModel.fromJson(json);

          expect(result.data, isEmpty);
          expect(result.pagination, isNull);
        },
      );

      test(
        'deve criar ExtratoAcertoGeralModel com lista vazia de data quando json for um Map vazio',
        () {
          final json = <String, dynamic>{};

          final result = ExtratoAcertoGeralModel.fromJson(json);

          expect(result.data, isEmpty);
          expect(result.pagination, isNull);
        },
      );

      test(
        'deve lançar TypeError quando data não for uma List',
        () {
          final json = {
            'data': 'lista_invalida',
            'pagination': tPaginacaoJson,
          };

          expect(
            () => ExtratoAcertoGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando um item de data tiver campo com tipo inválido em ExtratoAcertoModel',
        () {
          final json = {
            'data': [
              {
                'id': '1', 
                'dataacerto': '2026-09-30',
                'codigo': 1001,
                'situacao': 'Aprovado',
                'situacao_id': 2,
              }
            ],
            'pagination': tPaginacaoJson,
          };

          expect(
            () => ExtratoAcertoGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando pagination não for um Map<String, dynamic>',
        () {
          final json = {
            'data': [tExtratoAcertoJson],
            'pagination': 'paginacao_invalida',
          };

          expect(
            () => ExtratoAcertoGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando pagination contiver campo com tipo inválido',
        () {
          final json = {
            'data': [tExtratoAcertoJson],
            'pagination': {
              'current_page': '1', 
              'per_page': 10,
              'total_items': 50,
              'total_pages': 5,
            },
          };

          expect(
            () => ExtratoAcertoGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });
  });
}