import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/contrato_model.dart';
import 'package:gestop/app/features/home/data/models/situacao_contrato_model.dart';
import 'package:gestop/app/features/home/data/models/template_contrato_model.dart';

void main() {
  group('ContratoModel', () {
    final tSituacaoJson = <String, dynamic>{
      'id': 1,
      'nome': 'Ativo',
    };

    final tTemplateJson = <String, dynamic>{
      'id': 10,
      'nome': 'Contrato de Prestação de Serviços',
      'codigo': 1001,
    };

    final tSituacaoModel = SituacaoContratoModel.fromJson(tSituacaoJson);
    final tTemplateModel = TemplateContratoModel.fromJson(tTemplateJson);

    group('fromJson', () {
      test(
        'deve criar ContratoModel corretamente quando json for válido',
        () {
          final json = {
            'id': 101,
            'situacao_contrato_id': 1,
            'caminhocontrato': '/storage/contratos/101.pdf',
            'data_assinatura': '2026-09-29 10:00:00',
            'vigencia_inicio': '2026-01-01',
            'vigencia_final': '2026-12-31',
            'situacao': tSituacaoJson,
            'template': tTemplateJson,
          };

          final result = ContratoModel.fromJson(json);

          expect(result.id, 101);
          expect(result.situacaoContratoId, 1);
          expect(result.caminhocontrato, '/storage/contratos/101.pdf');
          expect(result.dataAssinatura, '2026-09-29 10:00:00');
          expect(result.vigenciaInicio, '2026-01-01');
          expect(result.vigenciaFinal, '2026-12-31');
          expect(result.situacao, isA<SituacaoContratoModel>());
          expect(result.template, isA<TemplateContratoModel>());
        },
      );

      test(
        'deve criar ContratoModel com campos opcionais nulos',
        () {
          final json = {
            'id': 101,
            'situacao_contrato_id': 1,
            'caminhocontrato': null,
            'data_assinatura': null,
            'vigencia_inicio': null,
            'vigencia_final': null,
            'situacao': tSituacaoJson,
            'template': tTemplateJson,
          };

          final result = ContratoModel.fromJson(json);

          expect(result.id, 101);
          expect(result.situacaoContratoId, 1);
          expect(result.caminhocontrato, isNull);
          expect(result.dataAssinatura, isNull);
          expect(result.vigenciaInicio, isNull);
          expect(result.vigenciaFinal, isNull);
        },
      );

      test(
        'deve lançar TypeError quando id for inválido',
        () {
          final json = {
            'id': '101',
            'situacao_contrato_id': 1,
            'situacao': tSituacaoJson,
            'template': tTemplateJson,
          };

          expect(
            () => ContratoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando situacao_contrato_id for inválido',
        () {
          final json = {
            'id': 101,
            'situacao_contrato_id': '1',
            'situacao': tSituacaoJson,
            'template': tTemplateJson,
          };

          expect(
            () => ContratoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando situacao for inválida',
        () {
          final json = {
            'id': 101,
            'situacao_contrato_id': 1,
            'situacao': 'Ativo',
            'template': tTemplateJson,
          };

          expect(
            () => ContratoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando template for inválido',
        () {
          final json = {
            'id': 101,
            'situacao_contrato_id': 1,
            'situacao': tSituacaoJson,
            'template': 123,
          };

          expect(
            () => ContratoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });

    group('toJson', () {
      test(
        'deve converter ContratoModel para Map<String, dynamic>',
        () {
          final model = ContratoModel(
            id: 101,
            situacaoContratoId: 1,
            caminhocontrato: '/storage/contratos/101.pdf',
            dataAssinatura: '2026-09-29 10:00:00',
            vigenciaInicio: '2026-01-01',
            vigenciaFinal: '2026-12-31',
            situacao: tSituacaoModel,
            template: tTemplateModel,
          );

          final result = model.toJson();

          expect(
            result,
            {
              'id': 101,
              'situacao_contrato_id': 1,
              'caminhocontrato': '/storage/contratos/101.pdf',
              'data_assinatura': '2026-09-29 10:00:00',
              'vigencia_inicio': '2026-01-01',
              'vigencia_final': '2026-12-31',
              'template': tTemplateModel.toJson(),
            },
          );
        },
      );

      test(
        'deve converter ContratoModel para Map com campos opcionais nulos',
        () {
          final model = ContratoModel(
            id: 101,
            situacaoContratoId: 1,
            situacao: tSituacaoModel,
            template: tTemplateModel,
            caminhocontrato: null,
            dataAssinatura: null,
            vigenciaInicio: null,
            vigenciaFinal: null,
          );

          final result = model.toJson();

          expect(result['caminhocontrato'], isNull);
          expect(result['data_assinatura'], isNull);
          expect(result['vigencia_inicio'], isNull);
          expect(result['vigencia_final'], isNull);
        },
      );
    });
  });
}