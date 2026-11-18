// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:uikit/uikit.dart';

import 'package:gestop/app/core/controllers/url_files/url_files_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/presentation/controller/reserva_carro/reserva_carro_controller.dart';
import 'package:gestop/app/features/home/presentation/widgets/details/carro_detail_widget.dart';
import 'package:gestop/app/features/home/presentation/widgets/page_item/page_item_widget.dart';
import 'package:gestop/app/features/home/presentation/widgets/status_document/card_item_menu_status_reservation_car_widget.dart';

class ListAllReservationCarsWidgets extends StatelessWidget {
  final bool reservaAtiva;
  ListAllReservationCarsWidgets({super.key, this.reservaAtiva = false});
  final reservedCarsController = Injector.get<ReservaCarroController>();
  final urlFilesController = Injector.get<UrlFilesController>();

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (context) {
        if (reservedCarsController.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (reservedCarsController.isServerError) {
          return Center(
            child: BannerDefault(
              image: ImageConstant.serverError,
              text: TextConstant.serverError,
            ),
          );
        }

        final reserve = reservedCarsController.reservas;

        if (reserve == null || reserve.isEmpty) {
          return Center(
            child: BannerDefault(
              image: ImageConstant.empty,
              text: TextConstant.emptyCars,
            ),
          );
        }

        return SingleChildScrollView(
          child: ContentDefault(
            child: Column(
              children: [
                Column(
                  children: reserve
                      .map(
                        (e) => Padding(
                          padding: const EdgeInsets.only(bottom: SizeToken.sm),
                          child: CardItemMenuStatusReservationCarWidget(
                            reserva: e,
                            subtitleWidget: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextLabelL5Success(
                                  text: TextConstant.monetaryRentValue(
                                    e.carro.valorAluguer ?? 0,
                                  ),
                                ),
                                TextLabelL7Dark(
                                  text: TextConstant.monetaryDepositValue(
                                    e.carro.valorCaucao ?? 0,
                                  ),
                                ),
                              ],
                            ),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CarroDetailWidget(
                                  reservaAtiva: reservaAtiva,
                                  id: e.carro.id,
                                  data: e.carro,
                                ),
                              ),
                            ),
                            status: e.statusReserva,
                            image: SizedBox(
                              height: 80,
                              width: 80,
                              child: SmartNetworkImage(
                                borderRadius: BorderRadius.circular(
                                  SizeToken.xxs,
                                ),
                                imagePath: e.carro.imagens.first.imagem,
                                baseUrl: urlFilesController.currentUrl,
                                fit: BoxFit.cover,
                                errorWidget: (context, url, error) {
                                  if (!urlFilesController.isUsingFallback) {
                                    WidgetsBinding.instance
                                        .addPostFrameCallback((_) {
                                          urlFilesController.tryFallbackUrl();
                                        });
                                    return const Center(
                                      child: CircularProgressIndicator(),
                                    );
                                  }
                                  return Center(
                                    child: IconLargeDark(
                                      icon: IconConstant.directionsCar,
                                      height: SizeToken.md,
                                    ),
                                  );
                                },
                              ),
                            ),
                            leadingIcon: IconConstant.carTag,
                            subtitle: e.tipoReserva,
                            title:
                                '${e.carro.marca ?? ''} ${e.carro.modelo ?? ''} ${e.carro.ano ?? ''}',
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: SizeToken.md),
                PageItemWidget(
                  totalPages: reservedCarsController.totalPages,
                  currentPage: reservedCarsController.currentPage,
                  onPressed: reservedCarsController.changePage,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
