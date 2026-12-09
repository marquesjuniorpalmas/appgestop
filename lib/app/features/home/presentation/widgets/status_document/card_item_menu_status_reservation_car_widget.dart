// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/services/share/share_service.dart';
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
import 'package:timezone/timezone.dart' as tz;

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
  final shareService = Injector.get<ShareService>();

  final resultMessageService = Injector.get<ResultMessageService>();

  Future<void> selecionarData(BuildContext context) async {
    final lisboa = tz.getLocation('Europe/Lisbon');
    tz.TZDateTime dataInicial = tz.TZDateTime.now(lisboa);

    if (dataInicial.weekday == DateTime.saturday) {
      dataInicial = dataInicial.add(const Duration(days: 2));
    } else if (dataInicial.weekday == DateTime.sunday) {
      dataInicial = dataInicial.add(const Duration(days: 1));
    }

    final DateTime? dataSelecionada = await showDatePicker(
      context: context,
      initialDate: dataInicial,
      firstDate: tz.TZDateTime.now(lisboa),
      lastDate: tz.TZDateTime(lisboa, 2100),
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

    if (dataSelecionada == null) return;

    final tz.TZDateTime agoraLisboa = tz.TZDateTime.now(lisboa);

    final TimeOfDay? horarioSelecionado = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(agoraLisboa),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            timePickerTheme: TimePickerThemeData(
              backgroundColor: ColorToken.light,
              dialHandColor: ColorToken.info,
              dialBackgroundColor: ColorToken.neutral,
              hourMinuteColor: ColorToken.info,
              hourMinuteTextColor: ColorToken.light,
              dayPeriodColor: ColorToken.info,
              dayPeriodTextColor: ColorToken.light,
              entryModeIconColor: ColorToken.dark,
              helpTextStyle: const TextStyle(color: ColorToken.dark),
            ),
            colorScheme: Theme.of(context).colorScheme.copyWith(
              primary: ColorToken.info,
              onPrimary: ColorToken.light,
              surface: ColorToken.light,
              onSurface: ColorToken.dark,
            ),
          ),
          child: child!,
        );
      },
    );

    if (horarioSelecionado == null) return;

    final tz.TZDateTime dataHoraDevolucao = tz.TZDateTime(
      lisboa,
      dataSelecionada.year,
      dataSelecionada.month,
      dataSelecionada.day,
      horarioSelecionado.hour,
      horarioSelecionado.minute,
    );

    final tz.TZDateTime agoraSemSegundos = tz.TZDateTime(
      lisboa,
      agoraLisboa.year,
      agoraLisboa.month,
      agoraLisboa.day,
      agoraLisboa.hour,
      agoraLisboa.minute,
    );

    if (dataHoraDevolucao.isBefore(agoraSemSegundos)) {
      if (!context.mounted) return;
      resultMessageService.showMessageError(
        TextConstant.errorTimerPortugal,
        title: TextConstant.invalidScheduleError,
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      builder: (context) => Observer(
        builder: (context) {
          final dataFormatadaPT = DateFormat(
            'dd/MM/yyyy HH:mm',
          ).format(dataHoraDevolucao);

          final dataFormatadaEnvio = DateFormat(
            'yyyy-MM-dd HH:mm:ss',
          ).format(dataHoraDevolucao);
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
                                    icon: IconConstant.carTagSolid,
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
                    trailing: IconButtonMediumDark(
                      durationTootip: 90,
                      messageTootip:
                          (reserva.dataDevolucao != null &&
                              reserva.dataDevolucaoAceita == 'SOLICITADO')
                          ? TextConstant.vehicleReturnDateUpdateInfo(
                              DataTimeMask.toDateTimeAsBr(
                                reserva.dataDevolucao.toString(),
                              ),
                            )
                          : (reserva.dataDevolucao != null &&
                                reserva.dataDevolucaoAceita == 'REPROVADO')
                          ? TextConstant.vehicleReturnDateFailedInfo(
                              DataTimeMask.toDateTimeAsBr(
                                reserva.dataDevolucao.toString(),
                              ),
                              reserva.motivoReprovacaoDataDevolucao!,
                            )
                          : (reserva.dataDevolucao != null &&
                                reserva.dataDevolucaoAceita == 'APROVADO')
                          ? TextConstant.vehicleReturnDateSuccessInfo(
                              DataTimeMask.toDateTimeAsBr(
                                reserva.dataDevolucao.toString(),
                              ),
                            )
                          : TextConstant.vehicleReturnDateAddInfo,
                      icon: IconConstant.info,
                      borderRadius: SizeToken.xs,
                      backgroundColor: ColorToken.primaryDark.withValues(
                        alpha: 0.1,
                      ),
                      colorIcon: ColorToken.primaryDark,
                    ),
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
                                  DataTimeMask.toDateTimeAsBr(
                                    reserva.dataDevolucao.toString(),
                                  ),
                                ),
                              )
                            : (reserva.dataDevolucao != null &&
                                  reserva.dataDevolucaoAceita == 'REPROVADO')
                            ? TextLabelL7Dark(
                                text: TextConstant.failedReturnDateMessage(
                                  DataTimeMask.toDateTimeAsBr(
                                    reserva.dataDevolucao.toString(),
                                  ),
                                  reserva.motivoReprovacaoDataDevolucao!,
                                ),
                              )
                            : (reserva.dataDevolucao != null &&
                                  reserva.dataDevolucaoAceita == 'APROVADO')
                            ? TextLabelL7Dark(
                                text: TextConstant.successReturnDateMessage(
                                  DataTimeMask.toDateTimeAsBr(
                                    reserva.dataDevolucao.toString(),
                                  ),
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
                                  DataTimeMask.toDateTimeAsBr(
                                    reserva.dataDevolucao.toString(),
                                  ),
                                )
                              : (reserva.dataDevolucao != null &&
                                    reserva.dataDevolucaoAceita == 'REPROVADO')
                              ? TextConstant.failedReturnDateValue
                              : (reserva.dataDevolucao != null &&
                                    reserva.dataDevolucaoAceita == 'APROVADO')
                              ? TextConstant.successReturnDateValue(
                                  DataTimeMask.toDateTimeAsBr(
                                    reserva.dataDevolucao.toString(),
                                  ),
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
              child: Column(
                spacing: SizeToken.sm,
                children: [
                  CardItemMenuPrimary(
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
                                  icon: IconMediumSuccess(
                                    icon: IconConstant.success,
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
                    trailing: IconButtonMediumDark(
                      durationTootip: 90,
                      messageTootip: (reserva.dataRetirada == null)
                          ? TextConstant.waitVehiclePickUpDate
                          : TextConstant.waitVehiclePickUpDateAt(
                              DataTimeMask.toDateTimeAsBr(
                                reserva.dataRetirada.toString(),
                              ),
                              TextConstant.addressApp,
                            ),
                      icon: IconConstant.info,
                      borderRadius: SizeToken.xs,
                      backgroundColor: ColorToken.primaryDark.withValues(
                        alpha: 0.1,
                      ),
                      colorIcon: ColorToken.primaryDark,
                    ),
                    leadingIcon: leadingIcon,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: SizeToken.xs,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: ButtonSmallDark(
                          colorText: reserva.dataRetirada == null
                              ? ColorToken.primary
                              : ColorToken.light,
                          isActive: false,
                          borderRadius: SizeToken.xs,
                          text: reserva.dataRetirada == null
                              ? TextConstant.waitPickupDate
                              : TextConstant.removeVehicleAt(
                                  DataTimeMask.toDateTimeAsBr(
                                    reserva.dataRetirada.toString(),
                                  ),
                                ),
                          icon: reserva.dataRetirada == null
                              ? IconConstant.schedule
                              : IconConstant.error,
                          backgroundColor: reserva.dataRetirada != null
                              ? ColorToken.primary
                              : ColorToken.semiPrimary,
                          isLoading: false,
                          onPressed: null,
                        ),
                      ),
                      if (reserva.dataRetirada != null)
                        Padding(
                          padding: const EdgeInsets.only(left: SizeToken.xxs),
                          child: TextLabelL6Dark(
                            text: TextConstant.pickUpAddressAt(
                              TextConstant.addressApp,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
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
                      spacing: SizeToken.xs,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        IconButtonMediumDark(
                          durationTootip: 90,
                          messageTootip:
                              (reserva.comprovanteTransferencia != null)
                              ? TextConstant.sentProofPaymentMessage
                              : TextConstant.updateProofPaymentMessage,
                          icon: IconConstant.info,
                          borderRadius: SizeToken.xs,
                          backgroundColor: ColorToken.primaryDark.withValues(
                            alpha: 0.1,
                          ),
                          colorIcon: ColorToken.primaryDark,
                        ),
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
                                              .SOLICITADO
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
                  if (reserva.comprovanteTransferencia == null)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: SizeToken.xs,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Observer(
                              builder: (context) {
                                return InputCopy(
                                  hintText: TextConstant.ibanCurrent,
                                  sufixIcon: IconConstant.contentCopy,
                                  sufixOnTap: () async {
                                    await shareService.copyTextLink(
                                      TextConstant.ibanCurrent,
                                      TextConstant.successCopiedTitle(
                                        TextConstant.iban,
                                      ),
                                      TextConstant.successCopiedMessage(
                                        TextConstant.iban,
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: SizeToken.xxs),
                          child: TextLabelL6Dark(
                            text: TextConstant.clickFieldIbanAbove,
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
                trailing: IconButtonMediumDark(
                  durationTootip: 90,
                  messageTootip: TextConstant.vehicleReturnInfo(
                    DataTimeMask.toDateTimeAsBr(
                      reserva.dataDevolucao.toString(),
                    ),
                  ),
                  icon: IconConstant.info,
                  borderRadius: SizeToken.xs,
                  backgroundColor: ColorToken.primaryDark.withValues(
                    alpha: 0.1,
                  ),
                  colorIcon: ColorToken.primaryDark,
                ),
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
                    trailing: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      spacing: SizeToken.xs,
                      children: [
                        IconButtonMediumDark(
                          durationTootip: 90,
                          messageTootip: TextConstant.defaultApplicationMessage,
                          icon: IconConstant.info,
                          borderRadius: SizeToken.xs,
                          backgroundColor: ColorToken.primaryDark.withValues(
                            alpha: 0.1,
                          ),
                          colorIcon: ColorToken.primaryDark,
                        ),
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
                                              .SOLICITADO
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
                ],
              ),
            ),
          ),
        );
    }
  }
}
