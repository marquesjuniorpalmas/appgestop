import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/cartao_frota_entity.dart';
import 'package:gestop/app/features/home/domain/repository/cartao_frota_repository.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/cartao_frota/cartao_frota_viewmodel.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class CartaoFrotaRepositoryMock extends Mock
    implements CartaoFrotaRepository {}

class ResultMessageServiceMock extends Mock
    implements ResultMessageService {}

void main() {
  late CartaoFrotaRepositoryMock repositoryMock;
  late ResultMessageServiceMock messageMock;
  late CartaoFrotaViewmodel viewmodel;

  final tFleetCards = [
    const CartaoFrotaEntity(
      id: 1,
      administradora: 'Shell',
      cartao: '123456789',
      validade: '12/28',
      pin: '1234',
      frota: 'Frota A',
      situacao: 'Ativo',
    ),
    const CartaoFrotaEntity(
      id: 2,
      administradora: 'Galp',
      cartao: '987654321',
      validade: '10/27',
      pin: '5678',
      frota: 'Frota B',
      situacao: 'Inativo',
    ),
  ];

  setUp(() {
    repositoryMock = CartaoFrotaRepositoryMock();
    messageMock = ResultMessageServiceMock();

    viewmodel = CartaoFrotaViewmodel(
      cartaoFrotaRepository: repositoryMock,
      resultMessageService: messageMock,
    );
  });

  group('CartaoFrotaViewmodel', () {
    group('listMe', () {
      test(
        'deve buscar e carregar lista de cartões de frota com sucesso',
        () async {
          when(
            () => repositoryMock.listMe(),
          ).thenAnswer(
            (_) async => Success(tFleetCards),
          );

          await viewmodel.listMe();

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);
          expect(viewmodel.fleetCards, equals(tFleetCards));

          verify(() => repositoryMock.listMe()).called(1);
          verifyNever(() => messageMock.showMessageError(any()));
        },
      );

      test(
        'deve exibir erro e definir serverError como true quando listMe falhar com RestException',
        () async {
          when(
            () => repositoryMock.listMe(),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: 'O sistema está fora do ar!',
                statusCode: 500,
              ),
            ),
          );

          when(() => messageMock.showMessageError(any())).thenReturn(null);

          await viewmodel.listMe();

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(() => repositoryMock.listMe()).called(1);
          verify(
            () => messageMock.showMessageError('O sistema está fora do ar!'),
          ).called(1);
        },
      );

      test(
        'deve exibir erro inesperado quando listMe falhar com exceção não mapeada',
        () async {
          when(
            () => repositoryMock.listMe(),
          ).thenAnswer(
            (_) async => Failure(
              Exception(),
            ),
          );

          when(() => messageMock.showMessageError(any())).thenReturn(null);

          await viewmodel.listMe();

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(() => repositoryMock.listMe()).called(1);
          verify(
            () => messageMock.showMessageError(TextConstant.unexpectedError),
          ).called(1);
        },
      );
    });
  });
}