import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/template_contrato_model.dart';
import 'package:gestop/app/features/home/domain/entities/template_contrato_entity.dart';

void main() {
  group('TemplateContratoModel', () {
    const tTemplateContratoModel = TemplateContratoModel(
      id: 10,
      nome: 'Contrato de Prestação de Serviços',
      codigo: 1001,
    );

    final tTemplateContratoJson = <String, dynamic>{
      'id': 10,
      'nome': 'Contrato de Prestação de Serviços',
      'codigo': 1001,
    };

    test('deve ser uma subclasse de TemplateContratoEntity', () {
      expect(tTemplateContratoModel, isA<TemplateContratoEntity>());
    });

    group('fromJson', () {
      test(
        'deve criar TemplateContratoModel corretamente quando json for válido',
        () {
          final result = TemplateContratoModel.fromJson(tTemplateContratoJson);

          expect(result, isA<TemplateContratoModel>());
          expect(result.id, 10);
          expect(result.nome, 'Contrato de Prestação de Serviços');
          expect(result.codigo, 1001);
        },
      );

      test(
        'deve lançar TypeError quando id for de tipo inválido',
        () {
          final json = {
            'id': '10', 
            'nome': 'Contrato de Prestação de Serviços',
            'codigo': 1001,
          };

          expect(
            () => TemplateContratoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando nome for de tipo inválido',
        () {
          final json = {
            'id': 10,
            'nome': 12345, 
            'codigo': 1001,
          };

          expect(
            () => TemplateContratoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando codigo for de tipo inválido',
        () {
          final json = {
            'id': 10,
            'nome': 'Contrato de Prestação de Serviços',
            'codigo': '1001', 
          };

          expect(
            () => TemplateContratoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando id for nulo',
        () {
          final json = {
            'id': null,
            'nome': 'Contrato de Prestação de Serviços',
            'codigo': 1001,
          };

          expect(
            () => TemplateContratoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando nome for nulo',
        () {
          final json = {
            'id': 10,
            'nome': null,
            'codigo': 1001,
          };

          expect(
            () => TemplateContratoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando codigo for nulo',
        () {
          final json = {
            'id': 10,
            'nome': 'Contrato de Prestação de Serviços',
            'codigo': null,
          };

          expect(
            () => TemplateContratoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });

    group('toJson', () {
      test(
        'deve converter TemplateContratoModel para Map<String, dynamic> corretamente',
        () {
          final result = tTemplateContratoModel.toJson();

          expect(result, isA<Map<String, dynamic>>());
          expect(result, tTemplateContratoJson);
        },
      );

      test(
        'deve conter todas as chaves esperadas no JSON gerado',
        () {
          final result = tTemplateContratoModel.toJson();

          expect(
            result.keys,
            containsAll(['id', 'nome', 'codigo']),
          );
        },
      );
    });
  });
}