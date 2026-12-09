// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/controllers/user/user_controller.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/enums/status_reserva_carro_enum.dart';
import 'package:gestop/app/features/home/presentation/controller/reserva_carro/reserva_carro_controller.dart';
import 'package:gestop/app/features/home/presentation/widgets/group/label/label_status_reservation_group_icon_text_widget.dart';
import 'package:gestop/app/features/home/presentation/widgets/lists/list_all_reservation_cars_widgets.dart';

class MyReservationCarsPage extends StatefulWidget {
  final String? initialStatus;
  const MyReservationCarsPage({super.key, this.initialStatus});

  @override
  State<MyReservationCarsPage> createState() => _MyReservationCarsPageState();
}

class _MyReservationCarsPageState extends State<MyReservationCarsPage> {
  final reservedCarsController = Injector.get<ReservaCarroController>();
  final userController = Injector.get<UserController>();

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    final statusToUse =
        widget.initialStatus ?? StatusReservaCarroEnum.SOLICITADO.status;
    if (userController.user?.reservaAtiva == null ||
        userController.user?.reservaAtiva == false) {
      await userController.details();
    }
    await reservedCarsController.changeStatusReserva(1, statusToUse);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async => await init(),
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const SizedBox(height: SizeToken.xl3),
                  ContentDefault(
                    child: Observer(
                      builder: (context) {
                        return Row(
                          children: [
                            IconButtonLargeDark(
                              onTap: () {
                                if (context.canPop()) {
                                  context.pop();
                                } else {
                                  context.go('/home');
                                }
                              },
                              icon: IconConstant.arrowLeft,
                            ),
                            const SizedBox(width: SizeToken.sm),
                            TextHeadlineH2(text: TextConstant.myReservations),
                          ],
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      bottom: SizeToken.md,
                      top: SizeToken.sm,
                    ),
                    child: DividerDefault(),
                  ),
                  LabelStatusReservationGroupIconTextWidget(
                    firstOnTap: () async =>
                        await reservedCarsController.changeStatusReserva(
                          reservedCarsController.currentPage,
                          StatusReservaCarroEnum.SOLICITADO.status,
                        ),
                    secoundOnTap: () async =>
                        await reservedCarsController.changeStatusReserva(
                          reservedCarsController.currentPage,
                          StatusReservaCarroEnum.RESERVADO_PARCIALMENTE.status,
                        ),

                    thirthOnTap: () async =>
                        await reservedCarsController.changeStatusReserva(
                          reservedCarsController.currentPage,
                          StatusReservaCarroEnum.RESERVADO.status,
                        ),
                    fourthOnTap: () async =>
                        await reservedCarsController.changeStatusReserva(
                          reservedCarsController.currentPage,
                          StatusReservaCarroEnum.ALUGADO.status,
                        ),
                    fifthOnTap: () async =>
                        await reservedCarsController.changeStatusReserva(
                          reservedCarsController.currentPage,
                          StatusReservaCarroEnum.DEVOLVIDO.status,
                        ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      bottom: SizeToken.md,
                      top: SizeToken.md,
                    ),
                    child: DividerDefault(),
                  ),
                ],
              ),
            ),
            SliverFillRemaining(
              hasScrollBody: true,
              child: ListAllReservationCarsWidgets(
                reservaAtiva: userController.user?.reservaAtiva ?? false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
