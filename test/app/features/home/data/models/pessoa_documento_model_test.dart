import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/pessoa_documento_model.dart';

void main() {
  group('PessoaDocumentoModel', () {
    group('fromJson', () {
      test(
        'deve criar PessoaDocumentoModel corretamente quando json for completo e válido',
        () {
          final json = {
            'id': 705,
            'pessoa_id': 10646,
            'tipo_documentos_id': 5,
            'tipo_documento_nome': 'Condutor-anexo cartão tvde',
            'caminho': 'app/output/2/condutor/10646/doc.pdf',
            'status': 'Iniciado - Aguardando Parceiro',
            'status_id': 1, // Testando como int
            'status_documento': 'Pendente',
            'data_enviado': '2026-06-06 10:00:00',
            'observacao': 'Qualquer Coisa',
          };

          final result = PessoaDocumentoModel.fromJson(json);

          expect(result.id, 705);
          expect(result.pessoaId, 10646);
          expect(result.tipoDocumentosId, 5);
          expect(result.tipoDocumentoNome, 'Condutor-anexo cartão tvde');
          expect(result.caminho, 'app/output/2/condutor/10646/doc.pdf');
          expect(result.status, 'Iniciado - Aguardando Parceiro');
          expect(result.statusId, 1); // Corrigido para int (retorno do _parseInt)
          expect(result.statusDocumento, 'Pendente');
          expect(result.dataEnviado, '2026-06-06 10:00:00');
          expect(result.observacao, 'Qualquer Coisa');
        },
      );

      test(
        'deve converter status_id corretamente quando vier como String (via _parseInt)',
        () {
          final json = {
            'id': 705,
            'pessoa_id': 10646,
            'caminho': 'app/output/2/condutor/10646/doc.pdf',
            'status_id': '2', // String que deve virar int
          };

          final result = PessoaDocumentoModel.fromJson(json);

          expect(result.statusId, 2);
        },
      );

      test('deve criar PessoaDocumentoModel com campos opcionais nulos', () {
        final json = {
          'id': 1,
          'pessoa_id': 10,
          'caminho': '/storage/documentos/documento.pdf',
          'observacao': null,
          'tipo_documentos_id': null,
          'tipo_documento_nome': null,
          'status': null,
          'status_id': null,
          'status_documento': null,
          'data_enviado': null,
        };

        final result = PessoaDocumentoModel.fromJson(json);

        expect(result.id, 1);
        expect(result.pessoaId, 10);
        expect(result.caminho, '/storage/documentos/documento.pdf');
        expect(result.observacao, isNull);
        expect(result.tipoDocumentosId, isNull);
        expect(result.tipoDocumentoNome, isNull);
        expect(result.status, isNull);
        expect(result.statusId, isNull);
        expect(result.statusDocumento, isNull);
        expect(result.dataEnviado, isNull);
      });

      test('deve lançar TypeError quando id for String', () {
        final json = {
          'id': '1',
          'pessoa_id': 10,
          'caminho': '/storage/documentos/documento.pdf',
          'observacao': 'Teste',
        };

        expect(
          () => PessoaDocumentoModel.fromJson(json),
          throwsA(isA<TypeError>()),
        );
      });

      test('deve lançar TypeError quando pessoa_id for String', () {
        final json = {
          'id': 1,
          'pessoa_id': '10',
          'caminho': '/storage/documentos/documento.pdf',
          'observacao': 'Teste',
        };

        expect(
          () => PessoaDocumentoModel.fromJson(json),
          throwsA(isA<TypeError>()),
        );
      });

      test('deve lançar TypeError quando caminho for inválido', () {
        final json = {
          'id': 1,
          'pessoa_id': 10,
          'caminho': 123,
          'observacao': 'Teste',
        };

        expect(
          () => PessoaDocumentoModel.fromJson(json),
          throwsA(isA<TypeError>()),
        );
      });
    });

    group('toJson', () {
      test('deve converter PessoaDocumentoModel completo para Map<String, dynamic>', () {
        const model = PessoaDocumentoModel(
          id: 705,
          pessoaId: 10646,
          tipoDocumentosId: 5,
          tipoDocumentoNome: 'Condutor-anexo cartão tvde',
          caminho: 'app/output/2/condutor/10646/doc.pdf',
          status: 'Iniciado - Aguardando Parceiro',
          statusId: 1,
          statusDocumento: 'Pendente',
          dataEnviado: '2026-06-06 10:00:00',
          observacao: 'Qualquer Coisa',
        );

        final result = model.toJson();

        expect(result, {
          'id': 705,
          'pessoa_id': 10646,
          'caminho': 'app/output/2/condutor/10646/doc.pdf',
          'observacao': 'Qualquer Coisa',
          'tipo_documentos_id': 5,
          'tipo_documento_nome': 'Condutor-anexo cartão tvde',
          'status': 'Iniciado - Aguardando Parceiro',
          'status_id': 1, 
          'status_documento': 'Pendente',
          'data_enviado': '2026-06-06 10:00:00',
        });
      });

      test('deve converter PessoaDocumentoModel com campos opcionais nulos para Map', () {
        const model = PessoaDocumentoModel(
          id: 1,
          pessoaId: 10,
          caminho: '/storage/documentos/documento.pdf',
          observacao: null,
        );

        final result = model.toJson();

        expect(result['id'], 1);
        expect(result['pessoa_id'], 10);
        expect(result['caminho'], '/storage/documentos/documento.pdf');
        expect(result['observacao'], isNull);
        expect(result['tipo_documentos_id'], isNull);
        expect(result['tipo_documento_nome'], isNull);
        expect(result['status'], isNull);
        expect(result['status_id'], isNull);
        expect(result['status_documento'], isNull);
        expect(result['data_enviado'], isNull);
      });
    });
  });
}