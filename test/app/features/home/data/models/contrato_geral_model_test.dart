import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/contrato_geral_model.dart';
import 'package:gestop/app/features/home/data/models/contrato_model.dart';
import 'package:gestop/app/features/home/data/models/paginacao_model.dart';
import 'package:gestop/app/features/home/domain/entities/contrato_geral_entity.dart';

void main() {
  group('ContratoGeralModel', () {
    final tSituacaoJson = <String, dynamic>{
      'id': 1,
      'nome': 'Ativo',
    };

    final tTemplateJson = <String, dynamic>{
      'id': 10,
      'nome': 'Contrato de Prestação de Serviços',
      'codigo': 1001,
    };

    final tContratoJson = <String, dynamic>{
      'id': 101,
      'situacao_contrato_id': 1,
      'caminhocontrato': '/storage/contratos/101.pdf',
      'data_assinatura': '2026-09-29 10:00:00',
      'vigencia_inicio': '2026-01-01',
      'vigencia_final': '2026-12-31',
      'situacao': tSituacaoJson,
      'template': tTemplateJson,
    };

    final tPaginacaoJson = <String, dynamic>{
      'current_page': 1,
      'per_page': 10,
      'total_items': 50,
      'total_pages': 5,
    };

    final tContratoModel = ContratoModel.fromJson(tContratoJson);
    final tPaginacaoModel = PaginacaoModel.fromJson(tPaginacaoJson);

    final tContratoGeralModel = ContratoGeralModel(
      data: [tContratoModel],
      pagination: tPaginacaoModel,
    );

    test('deve ser uma subclasse de ContratoGeralEntity', () {
      expect(tContratoGeralModel, isA<ContratoGeralEntity>());
    });

    group('fromJson', () {
      test(
        'deve criar ContratoGeralModel corretamente com todos os campos válidos',
        () {
          final json = {
            'data': [tContratoJson],
            'pagination': tPaginacaoJson,
          };

          final result = ContratoGeralModel.fromJson(json);

          expect(result, isA<ContratoGeralModel>());
          expect(result.data, isA<List<ContratoModel>>());
          expect(result.data.length, 1);
          expect(result.data.first.id, 101);
          expect(result.pagination, isA<PaginacaoModel>());
          expect(result.pagination?.currentPage, 1);
        },
      );

      test(
        'deve criar ContratoGeralModel com lista vazia e pagination nula quando ambos forem null',
        () {
          final json = <String, dynamic>{
            'data': null,
            'pagination': null,
          };

          final result = ContratoGeralModel.fromJson(json);

          expect(result.data, isEmpty);
          expect(result.pagination, isNull);
        },
      );

      test(
        'deve criar ContratoGeralModel com lista vazia de data quando json for um Map vazio',
        () {
          final json = <String, dynamic>{};

          final result = ContratoGeralModel.fromJson(json);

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
            () => ContratoGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando um item de data tiver estrutura de ContratoModel inválida',
        () {
          final json = {
            'data': [
              {
                'id': '101', 
                'situacao_contrato_id': 1,
                'situacao': tSituacaoJson,
                'template': tTemplateJson,
              }
            ],
            'pagination': tPaginacaoJson,
          };

          expect(
            () => ContratoGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando pagination não for um Map<String, dynamic>',
        () {
          final json = {
            'data': [tContratoJson],
            'pagination': 'paginacao_invalida',
          };

          expect(
            () => ContratoGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando pagination contiver campo com tipo inválido',
        () {
          final json = {
            'data': [tContratoJson],
            'pagination': {
              'current_page': '1', 
              'per_page': 10,
              'total_items': 50,
              'total_pages': 5,
            },
          };

          expect(
            () => ContratoGeralModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });
  });
}