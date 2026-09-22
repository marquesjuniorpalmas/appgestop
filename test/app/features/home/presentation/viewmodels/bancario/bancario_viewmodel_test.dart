import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/features/home/domain/entities/bancario_entity.dart';
import 'package:gestop/app/features/home/domain/repository/bancario_repository.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/bancario/bancario_viewmodel.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class BancarioRepositoryMock extends Mock implements BancarioRepository {}

class ResultMessageServiceMock extends Mock implements ResultMessageService {}

void main() {
  late BancarioRepositoryMock repositoryMock;
  late ResultMessageServiceMock messageMock;
  late BancarioViewmodel viewmodel;

  const tBancarioEntity = BancarioEntity(
    id: 1,
    pessoaId: 10646,
    mbway: '+351912345678',
    iban: 'PT50000000000000000000012',
    beneficiario: 'João Silva',
  );

  setUp(() {
    repositoryMock = BancarioRepositoryMock();
    messageMock = ResultMessageServiceMock();

    viewmodel = BancarioViewmodel(
      bancarioRepository: repositoryMock,
      resultMessageService: messageMock,
    );
  });

  group('BancarioViewmodel', () {
    group('showMe', () {
      test(
        'deve buscar e carregar dados bancários com sucesso',
        () async {
          when(
            () => repositoryMock.showMe(),
          ).thenAnswer(
            (_) async => const Success(tBancarioEntity),
          );

          await viewmodel.showMe();

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);
          expect(viewmodel.bank, equals(tBancarioEntity));

          verify(() => repositoryMock.showMe()).called(1);
          verifyNever(() => messageMock.showMessageError(any()));
        },
      );

      test(
        'deve definir serverError como true quando showMe falhar',
        () async {
          when(
            () => repositoryMock.showMe(),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: 'O sistema está fora do ar!',
                statusCode: 500,
              ),
            ),
          );

          await viewmodel.showMe();

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(() => repositoryMock.showMe()).called(1);
        },
      );
    });

    group('clean', () {
      test(
        'deve limpar os dados bancários (bank = null)',
        () async {
          viewmodel.bank = tBancarioEntity;
          viewmodel.clean();
          expect(viewmodel.bank, isNull);
        },
      );
    });
  });
}