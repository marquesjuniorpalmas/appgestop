// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_update_return_data.dart';
import 'package:gestop/app/features/home/presentation/pages/register_proof_payment_page.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:uikit/uikit.dart';

import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/reserva_carro_entity.dart';
import 'package:gestop/app/features/home/domain/enums/status_reserva_carro_enum.dart';
import 'package:gestop/app/features/home/presentation/controller/reserva_carro/reserva_carro_controller.dart';

class CardItemMenuStatusReservationCarWidget extends StatelessWidget {
  final ReservaCarroEntity reserva;
  final String status;
  final String title;
  final String subtitle;
  final String leadingIcon;
  final String? replacePendingSubtitleText;
  final Function()? onTap;
  final BorderRadius? borderRadiusOnTap;
  final Widget? image;
  final Widget subtitleWidget;
  CardItemMenuStatusReservationCarWidget({
    super.key,
    required this.reserva,
    required this.status,
    required this.title,
    required this.subtitle,
    required this.leadingIcon,
    this.replacePendingSubtitleText,
    this.onTap,
    this.borderRadiusOnTap,
    this.image,
    required this.subtitleWidget,
  });

  final reservaCarroController = Injector.get<ReservaCarroController>();

  Future<void> selecionarData(BuildContext context) async {
    DateTime dataInicial = DateTime.now();

    if (dataInicial.weekday == DateTime.saturday) {
      dataInicial = dataInicial.add(const Duration(days: 2));
    } else if (dataInicial.weekday == DateTime.sunday) {
      dataInicial = dataInicial.add(const Duration(days: 1));
    }

    final DateTime? dataSelecionada = await showDatePicker(
      context: context,
      initialDate: dataInicial,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      selectableDayPredicate: (DateTime day) {
        return day.weekday != DateTime.saturday &&
            day.weekday != DateTime.sunday;
      },
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: Theme.of(context).copyWith(
            datePickerTheme: DatePickerThemeData(
              todayBorder: const BorderSide(color: ColorToken.info, width: 2.0),
              todayForegroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return ColorToken.light;
                }
                return ColorToken.info;
              }),

              dayShape: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return const CircleBorder(
                    side: BorderSide(color: ColorToken.info, width: 2.0),
                  );
                }
                return const CircleBorder(side: BorderSide.none);
              }),
              dayForegroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return ColorToken.light;
                }
                return null;
              }),
              headerBackgroundColor: ColorToken.info,
              headerForegroundColor: ColorToken.light,
              dividerColor: ColorToken.info,
            ),
          ),
          child: Align(alignment: Alignment.center, child: child!),
        );
      },
    );

    if (dataSelecionada != null) {
      showModalBottomSheet(
        context: context,
        builder: (context) => Observer(
          builder: (context) {
            final dataFormatadaPT = DateFormat(
              'dd/MM/yyyy',
            ).format(dataSelecionada);

            final dataFormatadaEnvio = DateFormat(
              'yyyy-MM-dd HH:mm:ss',
            ).format(dataSelecionada);
            return ModalSheet(
              progressIsDark: true,
              iconBack: IconConstant.arrowLeft,
              title: TextConstant.returnMyCarReservationTitle(
                '${reserva.carro.marca ?? ''} ${reserva.carro.modelo ?? ''} ${reserva.carro.ano ?? ''}',
                dataFormatadaPT,
              ),
              description: TextBodyB1SemiDark(
                text: TextConstant.returnMyCarReservationDescription(
                  '${reserva.carro.marca ?? ''} ${reserva.carro.modelo ?? ''} ${reserva.carro.ano ?? ''}',
                ),
              ),
              isLoading: reservaCarroController.isLoading,
              cancelText: TextConstant.back,
              continueText: TextConstant.returnData,
              cancelOnTap: () {
                context.pop();
              },
              continueOnTap: () async {
                try {
                  final data = ReservaCarroUpdateReturnData(
                    id: reserva.id,
                    dataDevolucao: dataFormatadaEnvio,
                  );
                  await reservaCarroController.updateReturnDate(data);
                  context.pop();
                  context.push(
                    '/reservation-car/me',
                    extra: StatusReservaCarroEnum.ALUGADO.status,
                  );
                } catch (e) {
                  context.pop();
                }
              },
            );
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusEnum = StatusReservaCarroEnum.fromText(status);
    switch (statusEnum) {
      case StatusReservaCarroEnum.ALUGADO:
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(SizeToken.xs),
            border: Border.all(
              color:
                  (reserva.dataDevolucao != null &&
                      reserva.dataDevolucaoAceita == 'REPROVADO')
                  ? ColorToken.danger
                  : ColorToken.primary,
              width: 0.2,
            ),
          ),
          child: InkWell(
            borderRadius: borderRadiusOnTap,
            onTap: onTap,
            child: Container(
              decoration: BoxDecoration(
                color:
                    (reserva.dataDevolucao != null &&
                        reserva.dataDevolucaoAceita == 'REPROVADO')
                    ? ColorToken.semiDanger.withValues(alpha: 0.1)
                    : ColorToken.semiPrimary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(SizeToken.xs),
              ),
              padding: const EdgeInsets.all(SizeToken.sm),
              child: Column(
                spacing: SizeToken.sm,
                children: [
                  CardItemMenuSuccess(
                    image: image,
                    title: title,
                    subtitle: TextConstant.sendAt(subtitle),
                    subtitleWidget: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        subtitleWidget,
                        Padding(
                          padding: const EdgeInsets.only(top: SizeToken.xs),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              spacing: SizeToken.xxs,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                LabelSmallIcon(
                                  backgroundColor: ColorToken.semiPrimary,
                                  icon: IconMediumPrimary(
                                    icon: IconConstant.carTag,
                                    padding: 1.6,
                                  ),
                                ),
                                reserva.tipoReserva !=
                                        TextConstant.applicationReserved
                                            .toUpperCase()
                                    ? LabelTextSuccess(
                                        text:
                                            TextConstant.immediateBookingButton,
                                      )
                                    : LabelTextPrimary(
                                        text: TextConstant.applicationReserved,
                                      ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    trailingIcon: IconConstant.arrowForwardIos,
                    leadingIcon: leadingIcon,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    spacing: SizeToken.xs,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: SizeToken.xxs,
                        ),
                        child:
                            (reserva.dataDevolucao != null &&
                                reserva.dataDevolucaoAceita == 'SOLICITADO')
                            ? TextLabelL7Dark(
                                text: TextConstant.updateReturnDateMessage(
                                  reserva.dataDevolucao!,
                                ),
                              )
                            : (reserva.dataDevolucao != null &&
                                  reserva.dataDevolucaoAceita == 'REPROVADO')
                            ? TextLabelL7Dark(
                                text: TextConstant.failedReturnDateMessage(
                                  reserva.dataDevolucao!,
                                  reserva.motivoReprovacaoDataDevolucao!,
                                ),
                              )
                            : (reserva.dataDevolucao != null &&
                                  reserva.dataDevolucaoAceita == 'APROVADO')
                            ? TextLabelL7Dark(
                                text: TextConstant.successReturnDateMessage(
                                  reserva.dataDevolucao!,
                                ),
                              )
                            : TextLabelL7Dark(
                                text: TextConstant.defaultReturnDateMessage,
                              ),
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: ButtonSmallDark(
                          isActive: (reserva.dataDevolucaoAceita != 'APROVADO'),
                          colorText:
                              (reserva.dataDevolucao != null &&
                                  reserva.dataDevolucaoAceita == 'APROVADO')
                              ? ColorToken.success
                              : null,
                          borderRadius: SizeToken.xs,
                          text:
                              (reserva.dataDevolucao != null &&
                                  reserva.dataDevolucaoAceita == 'SOLICITADO')
                              ? TextConstant.updateReturnDateValue(
                                  reserva.dataDevolucao!.split(' ').last,
                                )
                              : (reserva.dataDevolucao != null &&
                                    reserva.dataDevolucaoAceita == 'REPROVADO')
                              ? TextConstant.failedReturnDateValue
                              : (reserva.dataDevolucao != null &&
                                    reserva.dataDevolucaoAceita == 'APROVADO')
                              ? TextConstant.successReturnDateValue(
                                  reserva.dataDevolucao!.split(' ').last,
                                )
                              : TextConstant.addReturnDate,
                          icon:
                              (reserva.dataDevolucao != null &&
                                  reserva.dataDevolucaoAceita == 'SOLICITADO')
                              ? IconConstant.schedule
                              : (reserva.dataDevolucao != null &&
                                    reserva.dataDevolucaoAceita == 'REPROVADO')
                              ? IconConstant.calendarMonth
                              : (reserva.dataDevolucao != null &&
                                    reserva.dataDevolucaoAceita == 'APROVADO')
                              ? IconConstant.success
                              : IconConstant.calendarMonth,
                          backgroundColor:
                              (reserva.dataDevolucao != null &&
                                  reserva.dataDevolucaoAceita == 'SOLICITADO')
                              ? ColorToken.primary
                              : (reserva.dataDevolucao != null &&
                                    reserva.dataDevolucaoAceita == 'REPROVADO')
                              ? ColorToken.danger
                              : (reserva.dataDevolucao != null &&
                                    reserva.dataDevolucaoAceita == 'APROVADO')
                              ? ColorToken.semiSuccess
                              : ColorToken.dark,
                          isLoading: false,
                          onPressed: () => selecionarData(context),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      case StatusReservaCarroEnum.RESERVADO:
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(SizeToken.xs),
            border: Border.all(color: ColorToken.success, width: 0.2),
          ),
          child: InkWell(
            borderRadius: borderRadiusOnTap,
            onTap: onTap,
            child: Container(
              decoration: BoxDecoration(
                color: ColorToken.semiSuccess.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(SizeToken.xs),
              ),
              padding: const EdgeInsets.all(SizeToken.sm),
              child: CardItemMenuPrimary(
                image: image,
                title: title,
                subtitle: TextConstant.sendAt(subtitle),
                subtitleWidget: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    subtitleWidget,
                    Padding(
                      padding: const EdgeInsets.only(top: SizeToken.xs),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          spacing: SizeToken.xxs,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            LabelSmallIcon(
                              backgroundColor: ColorToken.semiSuccess,
                              icon: IconMediumPrimary(
                                icon: IconConstant.success,
                                padding: 1.6,
                              ),
                            ),
                            reserva.tipoReserva !=
                                    TextConstant.applicationReserved
                                        .toUpperCase()
                                ? LabelTextSuccess(
                                    text: TextConstant.immediateBookingButton,
                                  )
                                : LabelTextPrimary(
                                    text: TextConstant.applicationReserved,
                                  ),
                            LabelTextSuccess(
                              text: reserva.dataAtualizacao.split(' ').last,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                trailingIcon: IconConstant.arrowForwardIos,
                leadingIcon: leadingIcon,
              ),
            ),
          ),
        );

      case StatusReservaCarroEnum.RESERVADO_PARCIALMENTE:
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(SizeToken.xs),
            border: Border.all(
              color: reserva.comprovanteTransferencia != null
                  ? ColorToken.secundary
                  : ColorToken.danger,
              width: 0.2,
            ),
          ),
          child: InkWell(
            borderRadius: borderRadiusOnTap,
            onTap: onTap,
            child: Container(
              decoration: BoxDecoration(
                color: reserva.comprovanteTransferencia != null
                    ? ColorToken.semiSecundary.withValues(alpha: 0.1)
                    : ColorToken.semiDanger.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(SizeToken.xs),
              ),
              padding: const EdgeInsets.all(SizeToken.sm),
              child: Column(
                spacing: SizeToken.sm,
                children: [
                  CardItemMenuSecundary(
                    trailing: Column(
                      spacing: 19,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        IconButtonMediumDark(
                          onTap: () {
                            showModalBottomSheet(
                              context: context,
                              builder: (context) => Observer(
                                builder: (context) {
                                  return ModalSheet(
                                    iconBack: IconConstant.arrowLeft,
                                    title: TextConstant.cancelMyCarReservationTitle(
                                      '${reserva.carro.marca ?? ''} ${reserva.carro.modelo ?? ''} ${reserva.carro.ano ?? ''}',
                                    ),
                                    description: TextBodyB1SemiDark(
                                      text: TextConstant.cancelMyCarReservationDescription(
                                        '${reserva.carro.marca ?? ''} ${reserva.carro.modelo ?? ''} ${reserva.carro.ano ?? ''}',
                                      ),
                                    ),
                                    isLoading: reservaCarroController.isLoading,
                                    cancelText: TextConstant.back,
                                    continueText: TextConstant.confirm,
                                    cancelOnTap: () {
                                      context.pop();
                                    },
                                    continueOnTap: () async {
                                      try {
                                        await reservaCarroController.cancel(
                                          reserva.id,
                                        );
                                        context.pop();
                                        context.push(
                                          '/reservation-car/me',
                                          extra: StatusReservaCarroEnum
                                              .CANCELADO
                                              .status,
                                        );
                                      } catch (e) {
                                        context.pop();
                                      }
                                    },
                                  );
                                },
                              ),
                            );
                          },
                          icon: IconConstant.close,
                          borderRadius: SizeToken.xs,
                          isBackgroundColor: true,
                          backgroundColor: ColorToken.danger.withValues(
                            alpha: 0.1,
                          ),
                          colorIcon: ColorToken.danger,
                        ),
                        if (reserva.comprovanteTransferencia == null)
                          LabelTextPrimary(text: '50,00 €'),
                      ],
                    ),
                    image: image,
                    title: title,
                    subtitle: TextConstant.sendAt(subtitle),
                    subtitleWidget: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        subtitleWidget,
                        Padding(
                          padding: const EdgeInsets.only(top: SizeToken.xs),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              spacing: SizeToken.xxs,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                LabelSmallIcon(
                                  backgroundColor: ColorToken.semiSecundary,
                                  icon: IconMediumSecundary(
                                    icon: IconConstant.euroSymbol,
                                    padding: 1.6,
                                  ),
                                ),
                                reserva.tipoReserva !=
                                        TextConstant.applicationReserved
                                            .toUpperCase()
                                    ? LabelTextSuccess(
                                        text:
                                            TextConstant.immediateBookingButton,
                                      )
                                    : LabelTextPrimary(
                                        text: TextConstant.applicationReserved,
                                      ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    leadingIcon: leadingIcon,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: SizeToken.xs,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: SizeToken.xxs,
                        ),
                        child: (reserva.comprovanteTransferencia != null)
                            ? TextLabelL7Dark(
                                text: TextConstant.sentProofPaymentMessage,
                              )
                            : TextLabelL7Dark(
                                text: TextConstant.updateProofPaymentMessage,
                              ),
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: ButtonSmallDark(
                          colorText: reserva.comprovanteTransferencia != null
                              ? ColorToken.primary
                              : null,
                          isActive: reserva.comprovanteTransferencia == null,
                          borderRadius: SizeToken.xs,
                          text: reserva.comprovanteTransferencia == null
                              ? TextConstant.sendProofPaymentionReserved
                              : TextConstant.proofUnderReview,
                          icon: reserva.comprovanteTransferencia == null
                              ? IconConstant.euroSymbol
                              : IconConstant.schedule,
                          backgroundColor:
                              reserva.comprovanteTransferencia != null
                              ? ColorToken.semiPrimary
                              : ColorToken.danger,
                          isLoading: false,
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    RegisterProofPaymentPage(id: reserva.id),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      case StatusReservaCarroEnum.DEVOLVIDO:
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(SizeToken.xs),
            border: Border.all(
              color: ColorToken.dark.withValues(alpha: 0.3),
              width: 0.2,
            ),
          ),
          child: InkWell(
            borderRadius: borderRadiusOnTap,
            onTap: onTap,
            child: Container(
              decoration: BoxDecoration(
                color: ColorToken.neutral.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(SizeToken.xs),
              ),
              padding: const EdgeInsets.all(SizeToken.sm),
              child: CardItemMenuNeutral(
                image: image,
                title: title,
                subtitle: TextConstant.sendAt(subtitle),
                subtitleWidget: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    subtitleWidget,
                    Container(
                      padding: const EdgeInsets.only(top: SizeToken.xs),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          spacing: SizeToken.xxs,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            LabelSmallIcon(
                              backgroundColor: ColorToken.neutral,
                              icon: IconMediumDark(
                                icon: IconConstant.directorySync,
                                padding: 1.6,
                              ),
                            ),
                            reserva.tipoReserva !=
                                    TextConstant.applicationReserved
                                        .toUpperCase()
                                ? LabelTextSuccess(
                                    text: TextConstant.immediateBookingButton,
                                  )
                                : LabelTextPrimary(
                                    text: TextConstant.applicationReserved,
                                  ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                trailingIcon: IconConstant.arrowForwardIos,
                leadingIcon: leadingIcon,
              ),
            ),
          ),
        );

      default:
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(SizeToken.xs),
            border: Border.all(color: ColorToken.warning, width: 0.2),
          ),
          child: InkWell(
            borderRadius: borderRadiusOnTap,
            onTap: onTap,
            child: Container(
              decoration: BoxDecoration(
                color: ColorToken.semiWarning.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(SizeToken.xs),
              ),
              padding: const EdgeInsets.all(SizeToken.sm),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: SizeToken.xs,
                children: [
                  CardItemMenuWarning(
                    trailing: IconButtonMediumDark(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) => Observer(
                            builder: (context) {
                              return ModalSheet(
                                iconBack: IconConstant.arrowLeft,
                                title: TextConstant.cancelMyCarReservationTitle(
                                  '${reserva.carro.marca ?? ''} ${reserva.carro.modelo ?? ''} ${reserva.carro.ano ?? ''}',
                                ),
                                description: TextBodyB1SemiDark(
                                  text: TextConstant.cancelMyCarReservationDescription(
                                    '${reserva.carro.marca ?? ''} ${reserva.carro.modelo ?? ''} ${reserva.carro.ano ?? ''}',
                                  ),
                                ),
                                isLoading: reservaCarroController.isLoading,
                                cancelText: TextConstant.back,
                                continueText: TextConstant.confirm,
                                cancelOnTap: () {
                                  context.pop();
                                },
                                continueOnTap: () async {
                                  try {
                                    await reservaCarroController.cancel(
                                      reserva.id,
                                    );
                                    context.pop();
                                    context.push(
                                      '/reservation-car/me',
                                      extra: StatusReservaCarroEnum
                                          .CANCELADO
                                          .status,
                                    );
                                  } catch (e) {
                                    context.pop();
                                  }
                                },
                              );
                            },
                          ),
                        );
                      },
                      icon: IconConstant.close,
                      borderRadius: SizeToken.xs,
                      isBackgroundColor: true,
                      backgroundColor: ColorToken.danger.withValues(alpha: 0.1),
                      colorIcon: ColorToken.danger,
                    ),
                    image: image,
                    title: title,
                    subtitle: TextConstant.sendAt(subtitle),
                    subtitleWidget: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        subtitleWidget,
                        Padding(
                          padding: const EdgeInsets.only(top: SizeToken.xs),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              spacing: SizeToken.xxs,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                LabelSmallIcon(
                                  backgroundColor: ColorToken.semiWarning,
                                  icon: IconMediumWarning(
                                    icon: IconConstant.schedule,
                                    padding: 1.6,
                                  ),
                                ),
                                reserva.tipoReserva !=
                                        TextConstant.applicationReserved
                                            .toUpperCase()
                                    ? LabelTextSuccess(
                                        text:
                                            TextConstant.immediateBookingButton,
                                      )
                                    : LabelTextPrimary(
                                        text: TextConstant.applicationReserved,
                                      ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    leadingIcon: leadingIcon,
                  ),
                  TextLabelL7Dark(text: TextConstant.defaultApplicationMessage),
                ],
              ),
            ),
          ),
        );
    }
  }
}
