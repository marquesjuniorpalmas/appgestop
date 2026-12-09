import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/controllers/url_files/url_files_controller.dart';
import 'package:gestop/app/core/controllers/user/user_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/core/utils/extensions/extension_text.dart';
import 'package:gestop/app/features/home/domain/enums/status_carro_enum.dart';
import 'package:gestop/app/features/home/presentation/controller/carro/carro_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/tipo_documento/tipo_documento_controller.dart';
import 'package:gestop/app/features/home/presentation/widgets/carousel/carousel_slider_home_widget.dart';
import 'package:gestop/app/features/home/presentation/widgets/details/carro_detail_widget.dart';
import 'package:gestop/app/features/home/presentation/widgets/lists/list_quick_card_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

class WellcomeWithMenuWidget extends StatelessWidget {
  WellcomeWithMenuWidget({super.key});
  final userController = Injector.get<UserController>();
  final tipoDocumetoController = Injector.get<TipoDocumentoController>();
  final carController = Injector.get<CarroController>();
  final urlFilesController = Injector.get<UrlFilesController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ContentDefault(child: CarouselSliderHomeWidget()),
        Observer(
          builder: (context) {
            return Padding(
              padding: const EdgeInsets.only(
                left: SizeToken.lg,
                right: SizeToken.lg,
                top: SizeToken.lg,
                bottom: SizeToken.md,
              ),
              child: TextHeadlineH1Dark(
                textAlign: TextAlign.center,
                text: userController.isLoading
                    ? TextConstant.loading
                    : userController.user?.name != null
                    ? TextConstant.wellcomeUser(
                        userController.user!.name.split(' ').first.capitalize(),
                      )
                    : TextConstant.goLoging,
              ),
            );
          },
        ),

        Padding(
          padding: const EdgeInsets.only(
            top: SizeToken.xxs,
            bottom: SizeToken.xs,
          ),
          child: DividerDefault(),
        ),
        ListQuickCardWidget(),
        Observer(
          builder: (context) {
            if (carController.isLoading) {
              return SizedBox(
                height: 270,
                child: const Center(child: CircularProgressIndicator()),
              );
            }

            if (carController.cars == null || carController.cars!.isEmpty) {
              return const SizedBox.shrink();
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    top: SizeToken.md,
                    bottom: SizeToken.xs,
                  ),
                  child: DividerDefault(),
                ),
                ContentDefault(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: SizeToken.sm),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextButtonIconLargeInfo(
                              text: TextConstant.carsForRent,
                              icon: IconConstant.trafficJamSolid,
                            ),
                            LinkSeeMoreIcon(
                              icon: IconConstant.arrowForwardIos,
                              text: TextConstant.seeMore,
                              onTap: () => context.push('/car'),
                            ),
                          ],
                        ),
                      ),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: List.generate(
                            carController.cars?.length ?? 0,
                            (index) {
                              final car = carController.cars?[index];

                              final bool isReserved =
                                  car?.statusReserva != null &&
                                  car?.statusReserva ==
                                      StatusCarroEnum.RESERVADO.status;
                              final hasImages =
                                  car?.imagens != null &&
                                  car!.imagens.isNotEmpty;
                              final imageName = hasImages
                                  ? car.imagens.first.imagem
                                  : null;
                              Widget imageWidget;
                              if (imageName != null && imageName.isNotEmpty) {
                                imageWidget = SmartNetworkImage(
                                  hasFilterGrey: isReserved,
                                  imagePath: imageName,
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
                                        height: SizeToken.xxl,
                                      ),
                                    );
                                  },
                                );
                              } else {
                                imageWidget = Center(
                                  child: IconLargeDark(
                                    icon: IconConstant.directionsCar,
                                    height: SizeToken.xxl,
                                  ),
                                );
                              }

                              return Padding(
                                padding: const EdgeInsets.only(
                                  right: SizeToken.sm,
                                ),
                                child: CarItemVertical(
                                  hasFixedWidth: true,
                                  iconLabelTop: IconConstant.bolt,
                                  image: imageWidget,
                                  title:
                                      '${car?.marca ?? ''} ${car?.modelo ?? ''} ${car?.ano ?? ''}',
                                  subtitle:
                                      TextConstant.subtitleCarItemVertical(
                                        car?.tipoCombustivel,
                                        car?.tipoCaixa,
                                      ),
                                  labelTop: car?.entregaImediata != null
                                      ? car!.entregaImediata == true
                                            ? TextConstant.immediateDelivery
                                            : null
                                      : null,
                                  price: car?.valorAluguer != null
                                      ? TextConstant.monetaryValue(
                                          car!.valorAluguer!,
                                        )
                                      : TextConstant.monetaryValue(0.00),
                                  labelBottom: isReserved
                                      ? LabelTextNeutral(
                                          text: TextConstant.reserved,
                                        )
                                      : LabelTextSuccess(
                                          text: TextConstant.available,
                                        ),
                                  onTap: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => CarroDetailWidget(
                                        id: car!.id,
                                        data: car,
                                        reservaAtiva:
                                            userController.user?.reservaAtiva ??
                                            false,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),

        Padding(
          padding: const EdgeInsets.only(
            top: SizeToken.lg,
            bottom: SizeToken.lg,
          ),
          child: DividerDefault(),
        ),
        Observer(
          builder: (context) {
            if (tipoDocumetoController.isLoading) {
              return const SizedBox(
                height: 60,
                child: Center(child: CircularProgressIndicator()),
              );
            }
            if (tipoDocumetoController.isServerError ||
                tipoDocumetoController.generalDocumentType == null) {
              return const SizedBox.shrink();
            }
            if (tipoDocumetoController.generalDocumentType!.pending < 1 &&
                tipoDocumetoController.generalDocumentType!.expired < 1) {
              return ContentDefault(
                child: ListTileQuickShortcutsCardStatus(
                  onTap: () => context.push('/document'),
                  title: TextConstant.youHaveNotPendingTitle,
                  subtitle: TextConstant.pendingDescription,
                  leadingIcon: IconConstant.verifieldUser,
                  isSuccessful: true,
                ),
              );
            }
            return ContentDefault(
              child: ListTileQuickShortcutsCardStatus(
                onTap: () => context.push('/document'),
                title: TextConstant.youHavePendingTitle,
                subtitle: TextConstant.pendingDescription,
                leadingIcon: IconConstant.privacyTip,
                isSuccessful: false,
              ),
            );
          },
        ),

        const Padding(
          padding: EdgeInsets.only(top: SizeToken.lg, bottom: SizeToken.xs),
          child: DividerDefault(),
        ),
        ContentDefault(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextButtonIconLargeInfo(
                text: TextConstant.household,
                icon: IconConstant.locationOnSolid,
              ),
              TextBodyB1Dark(text: TextConstant.addressApp),
            ],
          ),
        ),
        SizedBox(height: 120),
      ],
    );
  }
}
