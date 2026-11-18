import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/params/recibos_enviados/recibos_enviados_register_param.dart';
import 'package:gestop/app/features/home/domain/params/recibos_enviados/recibos_enviados_update_file_param.dart';
import 'package:gestop/app/features/home/domain/repository/recibos_enviados_repository.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/recibos_enviados/recibos_enviados_viewmodels.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class RecibosEnviadosRepositoryMock extends Mock
    implements RecibosEnviadosRepository {}

class ResultMessageServiceMock extends Mock implements ResultMessageService {}

void main() {
  late RecibosEnviadosRepositoryMock recibosEnviadosRepositoryMock;
  late ResultMessageServiceMock resultMessageServiceMock;
  late RecibosEnviadosViewmodels viewmodel;
  late RecibosEnviadosRegisterParam registerParam;
  late RecibosEnviadosUpdateFileParam updateParam;
  late File documento;

  setUp(() async {
    recibosEnviadosRepositoryMock = RecibosEnviadosRepositoryMock();
    resultMessageServiceMock = ResultMessageServiceMock();

    viewmodel = RecibosEnviadosViewmodels(
      recibosEnviadosRepository: recibosEnviadosRepositoryMock,
      resultMessageService: resultMessageServiceMock,
    );

    final tempDir = await Directory.systemTemp.createTemp();
    documento = File('${tempDir.path}/recibo.pdf');
    await documento.writeAsBytes([1, 2, 3, 4]);

    registerParam = RecibosEnviadosRegisterParam(
      documento: documento,
      valor: 150.00,
      descricao: 'Recibo de Teste',
      dateCreated: '2026-09-04',
      iva: 23.00,
      tipo: 'Fatura',
      contribuinte: '123456789',
      qrcode: 'https://exemplo.com/qrcode',
    );

    updateParam = RecibosEnviadosUpdateFileParam(id: 1, documento: documento);
  });

  group('RecibosEnviadosViewmodels', () {
    group('registerMe', () {
      test(
        'deve exibir mensagem de sucesso, definir serverError como false e desligar isLoading quando registrado com sucesso',
        () async {
          when(
            () => recibosEnviadosRepositoryMock.registerMe(registerParam),
          ).thenAnswer((_) async => Success(unit));

          when(
            () => resultMessageServiceMock.showMessageSuccess(any(), any()),
          ).thenAnswer((_) async {});

          final future = viewmodel.registerMe(registerParam);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isFalse);

          verify(
            () => recibosEnviadosRepositoryMock.registerMe(registerParam),
          ).called(1);
          verify(
            () => resultMessageServiceMock.showMessageSuccess(
              TextConstant.sucessRegisterReceiptsInvoiceTitle,
              TextConstant.sucessRegisterReceiptsInvoiceMessage,
            ),
          ).called(1);
          verifyNever(() => resultMessageServiceMock.showMessageError(any()));
        },
      );

      test(
        'deve definir serverError como true e desligar isLoading em caso de falha',
        () async {
          final tException = RestException(
            message: 'Erro ao salvar recibo',
            statusCode: 422,
          );

          when(
            () => recibosEnviadosRepositoryMock.registerMe(registerParam),
          ).thenAnswer((_) async => Failure(tException));

          final future = viewmodel.registerMe(registerParam);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isTrue);

          verify(
            () => recibosEnviadosRepositoryMock.registerMe(registerParam),
          ).called(1);
        },
      );
    });

    group('updateDocumento', () {
      test(
        'deve exibir mensagem de sucesso, definir serverError como false e desligar isLoading quando o documento for atualizado com sucesso',
        () async {
          when(
            () => recibosEnviadosRepositoryMock.updateDocumento(updateParam),
          ).thenAnswer((_) async => Success(unit));

          when(
            () => resultMessageServiceMock.showMessageSuccess(any(), any()),
          ).thenAnswer((_) async {});

          final future = viewmodel.updateDocumento(updateParam);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isFalse);

          verify(
            () => recibosEnviadosRepositoryMock.updateDocumento(updateParam),
          ).called(1);
          verify(
            () => resultMessageServiceMock.showMessageSuccess(
              TextConstant.sucessUpdateReceiptsInvoiceTitle,
              TextConstant.sucessUpdateReceiptsInvoiceMessage,
            ),
          ).called(1);
          verifyNever(() => resultMessageServiceMock.showMessageError(any()));
        },
      );

      test(
        'deve definir serverError como true e desligar isLoading em caso de falha na atualização',
        () async {
          final tException = RestException(
            message: 'Erro ao atualizar documento',
            statusCode: 422,
          );

          when(
            () => recibosEnviadosRepositoryMock.updateDocumento(updateParam),
          ).thenAnswer((_) async => Failure(tException));

          final future = viewmodel.updateDocumento(updateParam);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isTrue);

          verify(
            () => recibosEnviadosRepositoryMock.updateDocumento(updateParam),
          ).called(1);
        },
      );
    });
  });
}
