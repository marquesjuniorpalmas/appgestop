import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/features/home/domain/entities/carro_carta_verde_entity.dart';
import 'package:gestop/app/features/home/domain/entities/carro_geral_entity.dart';
import 'package:gestop/app/features/home/domain/entities/paginacao_entity.dart';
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

  const tCarroEntity = CarroCartaVerdeEntity(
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
          expect(viewmodel.carCard, equals(tCarroEntity));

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

    group('listAll', () {
      test(
        'deve buscar e carregar a lista de carros e paginação com sucesso',
        () async {
          final tCarroGeralEntity = CarroGeralEntity(
            data: const [],
            pagination: const PaginacaoEntity(
              currentPage: 1,
              perPage: 10,
              totalItems: 5,
              totalPages: 1,
            ),
          );

          when(
            () => repositoryMock.listAll(page: 1),
          ).thenAnswer(
            (_) async => Success(tCarroGeralEntity),
          );

          await viewmodel.listAll(page: 1);

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);
          expect(viewmodel.cars, equals([]));
          expect(viewmodel.currentPage, 1);
          expect(viewmodel.totalPages, 1);

          verify(() => repositoryMock.listAll(page: 1)).called(1);
          verifyNever(() => messageMock.showMessageError(any()));
        },
      );

      test(
        'deve exibir erro e definir serverError como true quando listAll falhar',
        () async {
          when(
            () => repositoryMock.listAll(page: 1),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: 'Erro ao listar carros!',
                statusCode: 500,
              ),
            ),
          );

          when(() => messageMock.showMessageError(any())).thenReturn(null);

          await viewmodel.listAll(page: 1);

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(() => repositoryMock.listAll(page: 1)).called(1);
        
        },
      );
    });

    group('clean', () {
      test(
        'deve limpar os dados do carro (carCard = null)',
        () async {
          viewmodel.carCard = tCarroEntity;
          viewmodel.clean();
          expect(viewmodel.carCard, isNull);
        },
      );
    });
  });
}