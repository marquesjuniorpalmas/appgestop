import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/pessoa_documento_model.dart';

void main() {
  group('PessoaDocumentoModel', () {
    group('fromJson', () {
      test(
        'deve criar PessoaDocumentoModel corretamente quando json for válido',
        () {
          final json = {
            'id': 1,
            'pessoa_id': 10,
            'pessoa_documentos_id': 5,
            'caminho': '/storage/documentos/documento.pdf',
            'status': 'iniciado',
            'observacao': 'Documento enviado',
          };

          final result = PessoaDocumentoModel.fromJson(json);

          expect(result.id, 1);
          expect(result.pessoaId, 10);
          expect(result.pessoaDocumentosId, 5);
          expect(
            result.caminho,
            '/storage/documentos/documento.pdf',
          );
          expect(
            result.status,
            'iniciado',
          );
          expect(
            result.observacao,
            'Documento enviado',
          );
        },
      );

      test(
        'deve criar PessoaDocumentoModel com observacao nula',
        () {
          final json = {
            'id': 1,
            'pessoa_id': 10,
            'pessoa_documentos_id': 5,
            'caminho': '/storage/documentos/documento.pdf',
            'status': 'iniciado',
            'observacao': null,
          };

          final result = PessoaDocumentoModel.fromJson(json);

          expect(result.id, 1);
          expect(result.pessoaId, 10);
          expect(result.pessoaDocumentosId, 5);
          expect(
            result.caminho,
            '/storage/documentos/documento.pdf',
          );
          expect(
            result.status,
            'iniciado',
          );
          expect(result.observacao, isNull);
        },
      );

      test(
        'deve lançar TypeError quando id for String',
        () {
          final json = {
            'id': '1',
            'pessoa_id': 10,
            'pessoa_documentos_id': 5,
            'caminho': '/storage/documentos/documento.pdf',
            'status': 'iniciado',
            'observacao': 'Teste',
          };

          expect(
            () => PessoaDocumentoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando pessoa_id for String',
        () {
          final json = {
            'id': 1,
            'pessoa_id': '10',
            'pessoa_documentos_id': 5,
            'caminho': '/storage/documentos/documento.pdf',
            'status': 'iniciado',
            'observacao': 'Teste',
          };

          expect(
            () => PessoaDocumentoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando pessoa_documentos_id for String',
        () {
          final json = {
            'id': 1,
            'pessoa_id': 10,
            'pessoa_documentos_id': '5',
            'caminho': '/storage/documentos/documento.pdf',
            'status': 'iniciado',
            'observacao': 'Teste',
          };

          expect(
            () => PessoaDocumentoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando caminho for inválido',
        () {
          final json = {
            'id': 1,
            'pessoa_id': 10,
            'pessoa_documentos_id': 5,
            'caminho': 123,
            'status': 'iniciado',
            'observacao': 'Teste',
          };

          expect(
            () => PessoaDocumentoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando status for int',
        () {
          final json = {
            'id': 1,
            'pessoa_id': 10,
            'pessoa_documentos_id': 5,
            'caminho': '/storage/documentos/documento.pdf',
            'status': 123,
            'observacao': 'Teste',
          };

          expect(
            () => PessoaDocumentoModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });

    group('toJson', () {
      test(
        'deve converter PessoaDocumentoModel para Map<String, dynamic>',
        () {
          const model = PessoaDocumentoModel(
            id: 1,
            pessoaId: 10,
            pessoaDocumentosId: 5,
            caminho: '/storage/documentos/documento.pdf',
            status: 'iniciado',
            observacao: 'Documento enviado',
          );

          final result = model.toJson();

          expect(
            result,
            {
              'id': 1,
              'pessoa_id': 10,
              'pessoa_documentos_id': 5,
              'caminho': '/storage/documentos/documento.pdf',
              'status': 'iniciado',
              'observacao': 'Documento enviado',
            },
          );
        },
      );

      test(
        'deve converter PessoaDocumentoModel para Map com observacao nula',
        () {
          const model = PessoaDocumentoModel(
            id: 1,
            pessoaId: 10,
            pessoaDocumentosId: 5,
            caminho: '/storage/documentos/documento.pdf',
            status: 'iniciado',
            observacao: null,
          );

          final result = model.toJson();

          expect(result['observacao'], isNull);
        },
      );
    });
  });
}