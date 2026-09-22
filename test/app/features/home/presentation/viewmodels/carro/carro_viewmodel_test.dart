import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/features/home/domain/entities/carro_entity.dart';
import 'package:gestop/app/features/home/domain/repository/carro_repository.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/carro/carro_viewmodel.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class CarroRepositoryMock extends Mock implements CarroRepository {}

class ResultMessageServiceMock extends Mock implements ResultMessageService {}

void main() {
  late CarroRepositoryMock repositoryMock;
  late ResultMessageServiceMock messageMock;
  late CarroViewmodel viewmodel;

  const tCarroEntity = CarroEntity(
    cartaVerde: 'path/to/carta_verde.pdf',
  );

  setUp(() {
    repositoryMock = CarroRepositoryMock();
    messageMock = ResultMessageServiceMock();

    viewmodel = CarroViewmodel(
      carroRepository: repositoryMock,
      resultMessageService: messageMock,
    );
  });

  group('CarroViewmodel', () {
    group('showCartaVerde', () {
      test(
        'deve buscar e carregar a carta verde com sucesso',
        () async {
          when(
            () => repositoryMock.showCartaVerde(),
          ).thenAnswer(
            (_) async => const Success(tCarroEntity),
          );

          await viewmodel.showCartaVerde();

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);
          expect(viewmodel.car, equals(tCarroEntity));

          verify(() => repositoryMock.showCartaVerde()).called(1);
          verifyNever(() => messageMock.showMessageError(any()));
        },
      );

      test(
        'deve exibir erro e definir serverError como true quando showCartaVerde falhar',
        () async {
          when(
            () => repositoryMock.showCartaVerde(),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: 'O sistema está fora do ar!',
                statusCode: 500,
              ),
            ),
          );

          when(() => messageMock.showMessageError(any())).thenReturn(null);

          await viewmodel.showCartaVerde();

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(() => repositoryMock.showCartaVerde()).called(1);
          verify(
            () => messageMock.showMessageError('O sistema está fora do ar!'),
          ).called(1);
        },
      );
    });

    group('clean', () {
      test(
        'deve limpar os dados do carro (car = null)',
        () async {
          viewmodel.car = tCarroEntity;
          viewmodel.clean();
          expect(viewmodel.car, isNull);
        },
      );
    });
  });
}