import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/features/home/domain/params/conta/conta_read_ia_param.dart';
import 'package:gestop/app/features/home/domain/repository/conta_repository.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/conta/conta_viewmodel.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class ContaRepositoryMock extends Mock implements ContaRepository {}

class ResultMessageServiceMock extends Mock implements ResultMessageService {}

class ContaReadIaParamMock extends Mock implements ContaReadIaParam {}

void main() {
  late ContaRepositoryMock contaRepositoryMock;
  late ResultMessageServiceMock resultMessageServiceMock;
  late ContaViewmodel viewmodel;
  late File fileMock;

  setUp(() async {
    contaRepositoryMock = ContaRepositoryMock();
    resultMessageServiceMock = ResultMessageServiceMock();

    viewmodel = ContaViewmodel(
      contaRepository: contaRepositoryMock,
      resultMessageService: resultMessageServiceMock,
    );

    final tempDir = await Directory.systemTemp.createTemp();
    fileMock = File('${tempDir.path}/documento.pdf');
    await fileMock.writeAsBytes([1, 2, 3, 4]);
  });

  group('ContaViewmodel', () {
    group('readDocsIa', () {
      final tContaReadIaParam = ContaReadIaParamMock();

      test(
        'deve atualizar contaReadIaParam, definir serverError como false e desligar isLoading em caso de sucesso',
        () async {
          when(() => contaRepositoryMock.readDocsIa(fileMock))
              .thenAnswer((_) async => Success(tContaReadIaParam));

          final future = viewmodel.readDocsIa(fileMock);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isFalse);
          expect(viewmodel.contaReadIaParam, equals(tContaReadIaParam));

          verify(() => contaRepositoryMock.readDocsIa(fileMock)).called(1);
          verifyNever(() => resultMessageServiceMock.showMessageError(any()));
        },
      );

      test(
        'deve definir serverError como true, redefinir contaReadIaParam para null, exibir mensagem de erro e desligar isLoading em caso de falha',
        () async {
          final tException = RestException(
            message: 'Erro ao processar documento via IA',
            statusCode: 422,
          );

          when(() => contaRepositoryMock.readDocsIa(fileMock))
              .thenAnswer((_) async => Failure(tException));

          when(() => resultMessageServiceMock.showMessageError(any()))
              .thenAnswer((_) async {});

          viewmodel.contaReadIaParam = tContaReadIaParam;

          final future = viewmodel.readDocsIa(fileMock);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isTrue);
          expect(viewmodel.contaReadIaParam, isNull);

          verify(() => contaRepositoryMock.readDocsIa(fileMock)).called(1);
          verify(
            () => resultMessageServiceMock.showMessageError(
              'Erro ao processar documento via IA',
            ),
          ).called(1);
        },
      );
    });

    group('clear', () {
      test('deve redefinir contaReadIaParam para null', () async {
        viewmodel.contaReadIaParam = ContaReadIaParamMock();

        await viewmodel.clear();

        expect(viewmodel.contaReadIaParam, isNull);
      });
    });
  });
}