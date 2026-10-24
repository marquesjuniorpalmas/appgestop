import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:result_dart/result_dart.dart';
import 'package:gestop/app/features/home/domain/entities/pessoa_entity.dart';
import 'package:gestop/app/features/home/domain/repository/pessoa_repository.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/pessoa/pessoa_viewmodel.dart';
import 'package:mocktail/mocktail.dart';

class PessoaRepositoryMock extends Mock implements PessoaRepository {}

class ResultMessageServiceMock extends Mock implements ResultMessageService {}

void main() {
  late PessoaRepositoryMock repositoryMock;
  late ResultMessageServiceMock messageMock;
  late PessoaViewmodel viewmodel;

  setUp(() {
    repositoryMock = PessoaRepositoryMock();
    messageMock = ResultMessageServiceMock();

    viewmodel = PessoaViewmodel(
      pessoaRepository: repositoryMock,
      resultMessageService: messageMock,
    );
  });

  group('PessoaViewmodel', () {
    group('showTvdeCard', () {
      test(
        'deve obter dados do cartão TVDE com sucesso',
        () async {
          const person = PessoaEntity(
            cartaoTvdeImagem: 'app/output/2/condutor/10646/tvde_card.png',
          );

          when(
            () => repositoryMock.showTvdeCard(),
          ).thenAnswer(
            (_) async => const Success(person),
          );

          await viewmodel.showTvdeCard();

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);
          expect(viewmodel.person, isNotNull);
          expect(viewmodel.person, equals(person));

          verify(
            () => repositoryMock.showTvdeCard(),
          ).called(1);

          verifyNever(
            () => messageMock.showMessageError(any()),
          );
        },
      );

      test(
        'deve exibir erro quando showTvdeCard retornar RestException',
        () async {
          when(
            () => repositoryMock.showTvdeCard(),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: TextConstant.errorDocumentDetailMessage,
                statusCode: 422,
              ),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.showTvdeCard();

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError(
              TextConstant.errorDocumentDetailMessage,
            ),
          ).called(1);
        },
      );
    });

    group('showGeneralInformation', () {
      test(
        'deve obter informações gerais da pessoa com sucesso',
        () async {
          const person = PessoaEntity(nome: 'Lázaro Martins');

          when(
            () => repositoryMock.showGeneralInformation(),
          ).thenAnswer(
            (_) async => const Success(person),
          );

          await viewmodel.showGeneralInformation();

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);
          expect(viewmodel.person, equals(person));

          verify(() => repositoryMock.showGeneralInformation()).called(1);
          verifyNever(() => messageMock.showMessageError(any()));
        },
      );

      test(
        'deve exibir erro quando showGeneralInformation falhar',
        () async {
          when(
            () => repositoryMock.showGeneralInformation(),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: 'O sistema está fora do ar!',
                statusCode: 500,
              ),
            ),
          );

          when(() => messageMock.showMessageError(any())).thenReturn(null);

          await viewmodel.showGeneralInformation();

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError('O sistema está fora do ar!'),
          ).called(1);
        },
      );
    });

    group('showGestaoFrota', () {
      test(
        'deve obter dados de gestão de frota com sucesso',
        () async {
          const fleetPerson = PessoaEntity(nome: 'Frota Gestão');

          when(
            () => repositoryMock.showGestaoFrota(),
          ).thenAnswer(
            (_) async => const Success(fleetPerson),
          );

          await viewmodel.showGestaoFrota();

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);
          expect(viewmodel.fleetPerson, equals(fleetPerson));

          verify(() => repositoryMock.showGestaoFrota()).called(1);
          verifyNever(() => messageMock.showMessageError(any()));
        },
      );

      test(
        'deve definir serverError como true quando showGestaoFrota falhar sem disparar mensagem',
        () async {
          when(
            () => repositoryMock.showGestaoFrota(),
          ).thenAnswer(
            (_) async => Failure(Exception()),
          );

          await viewmodel.showGestaoFrota();

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);
          expect(viewmodel.fleetPerson, isNull);

          verifyNever(() => messageMock.showMessageError(any()));
        },
      );
    });

    group('updatePersonType', () {
      test(
        'deve atualizar o tipo de pessoa com sucesso',
        () async {
          when(
            () => repositoryMock.updatePersonType(any()),
          ).thenAnswer(
            (_) async => const Success(unit),
          );

          await viewmodel.updatePersonType(1);

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);

          verify(
            () => repositoryMock.updatePersonType(1),
          ).called(1);

          verifyNever(
            () => messageMock.showMessageError(any()),
          );
        },
      );

      test(
        'deve exibir erro quando updatePersonType falhar',
        () async {
          when(
            () => repositoryMock.updatePersonType(any()),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: TextConstant.errorUpdatePersonTypeMessage,
                statusCode: 422,
              ),
            ),
          );

          when(() => messageMock.showMessageError(any())).thenReturn(null);

          await viewmodel.updatePersonType(1);

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError(
              TextConstant.errorUpdatePersonTypeMessage,
            ),
          ).called(1);
        },
      );
    });

    group('clean', () {
      test(
        'deve limpar os dados de person e fleetPerson definindo-os como nulos',
        () async {
          const person = PessoaEntity(cartaoTvdeImagem: 'path');
          const fleetPerson = PessoaEntity(nome: 'Frota');

          when(() => repositoryMock.showTvdeCard()).thenAnswer((_) async => const Success(person));
          when(() => repositoryMock.showGestaoFrota()).thenAnswer((_) async => const Success(fleetPerson));

          await viewmodel.showTvdeCard();
          await viewmodel.showGestaoFrota();
          
          expect(viewmodel.person, isNotNull);
          expect(viewmodel.fleetPerson, isNotNull);

          viewmodel.clean();

          expect(viewmodel.person, isNull);
          expect(viewmodel.fleetPerson, isNull);
        },
      );
    });
  });
}