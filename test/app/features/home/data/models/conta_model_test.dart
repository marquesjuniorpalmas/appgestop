import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/conta_model.dart';
import 'package:gestop/app/features/home/domain/params/conta/conta_read_ia_param.dart';

void main() {
  group('ContaModel', () {
    final tContaModelJson = {
      'issuer_tax_id': '123456789',
      'customer_tax_id': '987654321',
      'invoice_date': '2026-09-04',
      'invoice_number': 'INV-2026-001',
      'total_value': '150.75',
      'vat_amount': '34.67',
      'vat_rate': '23.0',
      'tipo': 'Fatura',
      'qrcode': 'https://exemplo.com/qrcode/123456',
      'campos_nao_lidos': 'nenhum',
    };

    const tContaModel = ContaModel(
      issuerTaxId: '123456789',
      customerTaxId: '987654321',
      invoiceDate: '2026-09-04',
      invoiceNumber: 'INV-2026-001',
      totalValue: '150.75',
      vatAmount: '34.67',
      vatRate: '23.0',
      tipo: 'Fatura',
      qrcode: 'https://exemplo.com/qrcode/123456',
      camposNaoLidos: 'nenhum',
    );

    test('deve ser uma subclasse de ContaReadIaParam', () {
      expect(tContaModel, isA<ContaReadIaParam>());
    });

    group('fromJson', () {
      test(
        'deve retornar um ContaModel válido quando o JSON estiver completamente preenchido',
        () {
          final result = ContaModel.fromJson(tContaModelJson);

          expect(result, isA<ContaModel>());
          expect(result.issuerTaxId, '123456789');
          expect(result.customerTaxId, '987654321');
          expect(result.invoiceDate, '2026-09-04');
          expect(result.invoiceNumber, 'INV-2026-001');
          expect(result.totalValue, '150.75');
          expect(result.vatAmount, '34.67');
          expect(result.vatRate, '23.0');
          expect(result.tipo, 'Fatura');
          expect(result.qrcode, 'https://exemplo.com/qrcode/123456');
          expect(result.camposNaoLidos, 'nenhum');
        },
      );

      test(
        'deve retornar um ContaModel válido quando os campos opcionais do JSON forem null',
        () {
          final Map<String, dynamic> jsonWithNulls = {
            'issuer_tax_id': null,
            'customer_tax_id': null,
            'invoice_date': null,
            'invoice_number': null,
            'total_value': null,
            'vat_amount': null,
            'vat_rate': null,
            'tipo': null,
            'qrcode': null,
            'campos_nao_lidos': null,
          };

          final result = ContaModel.fromJson(jsonWithNulls);

          expect(result, isA<ContaModel>());
          expect(result.issuerTaxId, isNull);
          expect(result.customerTaxId, isNull);
          expect(result.invoiceDate, isNull);
          expect(result.invoiceNumber, isNull);
          expect(result.totalValue, isNull);
          expect(result.vatAmount, isNull);
          expect(result.vatRate, isNull);
          expect(result.tipo, isNull);
          expect(result.qrcode, isNull);
          expect(result.camposNaoLidos, isNull);
        },
      );

      test(
        'deve instanciar com valores nulos quando o JSON estiver totalmente vazio',
        () {
          final Map<String, dynamic> emptyJson = {};

          final result = ContaModel.fromJson(emptyJson);

          expect(result, isA<ContaModel>());
          expect(result.issuerTaxId, isNull);
          expect(result.customerTaxId, isNull);
          expect(result.invoiceDate, isNull);
          expect(result.invoiceNumber, isNull);
          expect(result.totalValue, isNull);
          expect(result.vatAmount, isNull);
          expect(result.vatRate, isNull);
          expect(result.tipo, isNull);
          expect(result.qrcode, isNull);
          expect(result.camposNaoLidos, isNull);
        },
      );
    });

    group('toJson', () {
      test('deve retornar um Map<String, dynamic> com os dados corretos', () {
        final result = tContaModel.toJson();

        expect(result, isA<Map<String, dynamic>>());
        expect(result, tContaModelJson);
      });

      test(
        'deve conter valores nulos no Map retornado quando o modelo possuir propriedades nulas',
        () {
          const emptyModel = ContaModel(
            issuerTaxId: null,
            customerTaxId: null,
          );

          final result = emptyModel.toJson();

          expect(result, isA<Map<String, dynamic>>());
          expect(result, {
            'issuer_tax_id': null,
            'customer_tax_id': null,
            'invoice_date': null,
            'invoice_number': null,
            'total_value': null,
            'vat_amount': null,
            'vat_rate': null,
            'tipo': null,
            'qrcode': null,
            'campos_nao_lidos': null,
          });
        },
      );

      test('deve conter todas as chaves esperadas no JSON gerado', () {
        final result = tContaModel.toJson();

        expect(
          result.keys,
          containsAll([
            'issuer_tax_id',
            'customer_tax_id',
            'invoice_date',
            'invoice_number',
            'total_value',
            'vat_amount',
            'vat_rate',
            'tipo',
            'qrcode',
            'campos_nao_lidos',
          ]),
        );
      });
    });
  });
}