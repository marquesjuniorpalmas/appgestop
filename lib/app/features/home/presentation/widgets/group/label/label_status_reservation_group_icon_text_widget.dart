// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:uikit/uikit.dart';

import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/enums/status_reserva_carro_enum.dart';
import 'package:gestop/app/features/home/presentation/controller/reserva_carro/reserva_carro_controller.dart';

class LabelStatusReservationGroupIconTextWidget extends StatelessWidget {
  final void Function()? firstOnTap;
  final void Function()? secoundOnTap;
  final void Function()? thirthOnTap;
  final void Function()? fourthOnTap;
  final void Function()? fifthOnTap;

  LabelStatusReservationGroupIconTextWidget({
    super.key,
    this.firstOnTap,
    this.secoundOnTap,
    this.thirthOnTap,
    this.fourthOnTap,
    this.fifthOnTap,
  });

  final reservedCarsController = Injector.get<ReservaCarroController>();

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        final currentStatus = reservedCarsController.selectedStatus;

        return ContentDefault(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildItem(
                onTap: firstOnTap,
                statusValue: StatusReservaCarroEnum.SOLICITADO.status,
                currentStatus: currentStatus,
                label: TextConstant.requested,
                backgroundColor: ColorToken.semiWarning,
                icon: IconLargeWarning(icon: IconConstant.schedule, padding: 0),
              ),
              _buildItem(
                onTap: secoundOnTap,
                statusValue: StatusReservaCarroEnum.RESERVADO_PARCIALMENTE.status,
                currentStatus: currentStatus,
                label: TextConstant.pending,
                backgroundColor: ColorToken.semiSecundary,
                icon: IconLargeSecundary(icon: IconConstant.euroSymbol, padding: 0),
              ),
              _buildItem(
                onTap: thirthOnTap,
                statusValue: StatusReservaCarroEnum.RESERVADO.status,
                currentStatus: currentStatus,
                label: TextConstant.reserved,
                backgroundColor: ColorToken.semiSuccess,
                icon: IconLargeSuccess(icon: IconConstant.success, padding: 0),
              ),
              _buildItem(
                onTap: fourthOnTap,
                statusValue: StatusReservaCarroEnum.DEVOLVIDO.status,
                currentStatus: currentStatus,
                label: TextConstant.returned,
                backgroundColor: ColorToken.semiPrimary,
                icon: IconLargePrimary(icon: IconConstant.directorySync, padding: 0),
              ),
              _buildItem(
                onTap: fifthOnTap,
                statusValue: StatusReservaCarroEnum.CANCELADO.status,
                currentStatus: currentStatus,
                label: TextConstant.canceled,
                backgroundColor: ColorToken.neutral,
                icon: IconLargeDark(icon: IconConstant.block, padding: 0),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildItem({
    required VoidCallback? onTap,
    required String statusValue,
    required String? currentStatus,
    required String label,
    required Color backgroundColor,
    required Widget icon,
  }) {
    final isSelected = currentStatus == statusValue;

    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: 64,
        child: Column(
          spacing: SizeToken.xs,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            LabelIcon(
              backgroundColor: backgroundColor,
              icon: icon,
            ),
            isSelected
                ? TextBodyB2Info(
                    text: label,
                    textAlign: TextAlign.center,
                  )
                : TextBodyB2Dark(
                    text: label,
                    textAlign: TextAlign.center,
                  ),
          ],
        ),
      ),
    );
  }
}