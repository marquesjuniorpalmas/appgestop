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

      test(
        'deve exibir erro inesperado quando showTvdeCard falhar com exceção genérica',
        () async {
          when(
            () => repositoryMock.showTvdeCard(),
          ).thenAnswer(
            (_) async => Failure(
              Exception(),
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
              TextConstant.unexpectedError,
            ),
          ).called(1);
        },
      );
    });

    group('clean', () {
      test(
        'deve limpar os dados do person definindo-o como nulo',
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
          expect(viewmodel.person, isNotNull);

          viewmodel.clean();

          expect(viewmodel.person, isNull);
        },
      );
    });
  });
}