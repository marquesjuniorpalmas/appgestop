import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/params/recibos_enviados/recibos_enviados_register_param.dart';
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
  late RecibosEnviadosRegisterParam param;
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

    param = RecibosEnviadosRegisterParam(
      documento: documento,
      valor: 150.00,
      descricao: 'Recibo de Teste',
      dateCreated: '2026-09-04',
      iva: 23.00,
      tipo: 'Fatura',
      contribuinte: '123456789',
      qrcode: 'https://exemplo.com/qrcode',
    );
  });

  group('RecibosEnviadosViewmodels', () {
    group('registerMe', () {
      test(
        'deve exibir mensagem de sucesso, definir serverError como false e desligar isLoading quando registrado com sucesso',
        () async {
          when(() => recibosEnviadosRepositoryMock.registerMe(param))
              .thenAnswer((_) async => Success(unit));

          when(
            () => resultMessageServiceMock.showMessageSuccess(
              any(),
              any(),
            ),
          ).thenAnswer((_) async {});

          final future = viewmodel.registerMe(param);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isFalse);

          verify(() => recibosEnviadosRepositoryMock.registerMe(param))
              .called(1);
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
        'deve definir serverError como true, exibir mensagem de erro e desligar isLoading em caso de falha',
        () async {
          final tException = RestException(
            message: 'Erro ao salvar recibo',
            statusCode: 422,
          );

          when(() => recibosEnviadosRepositoryMock.registerMe(param))
              .thenAnswer((_) async => Failure(tException));

          when(() => resultMessageServiceMock.showMessageError(any()))
              .thenAnswer((_) async {});

          final future = viewmodel.registerMe(param);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isTrue);

          verify(() => recibosEnviadosRepositoryMock.registerMe(param))
              .called(1);
          verify(
            () => resultMessageServiceMock.showMessageError(
              'Erro ao salvar recibo',
            ),
          ).called(1);
          verifyNever(
            () => resultMessageServiceMock.showMessageSuccess(any(), any()),
          );
        },
      );
    });
  });
}