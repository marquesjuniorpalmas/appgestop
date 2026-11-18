import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/controllers/url_files/url_files_controller.dart';
import 'package:gestop/app/core/controllers/user/user_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/enums/status_carro_enum.dart';
import 'package:gestop/app/features/home/presentation/controller/carro/carro_controller.dart';
import 'package:gestop/app/features/home/presentation/widgets/details/carro_detail_widget.dart';
import 'package:gestop/app/features/home/presentation/widgets/page_item/page_item_widget.dart';
import 'package:uikit/uikit.dart';

class ListAllCarsWidgets extends StatelessWidget {
  ListAllCarsWidgets({super.key});
  final carController = Injector.get<CarroController>();
  final urlFilesController = Injector.get<UrlFilesController>();
  final userController = Injector.get<UserController>();

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (context) {
        if (carController.isLoading || userController.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (carController.isServerError) {
          return Center(
            child: BannerDefault(
              image: ImageConstant.serverError,
              text: TextConstant.serverError,
            ),
          );
        }

        final car = carController.cars;

        if (car == null || car.isEmpty) {
          return Center(
            child: BannerDefault(
              image: ImageConstant.empty,
              text: TextConstant.emptyCars,
            ),
          );
        }

        return SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: SizeToken.sm),
                child: Wrap(
                  spacing: SizeToken.xs,
                  runSpacing: SizeToken.md,
                  alignment: WrapAlignment.start,
                  children: List.generate(carController.cars?.length ?? 0, (
                    index,
                  ) {
                    final carItem = carController.cars?[index];

                    final bool isReserved =
                        carItem?.statusReserva != null &&
                        carItem?.statusReserva ==
                            StatusCarroEnum.RESERVADO.status;
                    final hasImages =
                        carItem?.imagens != null && carItem!.imagens.isNotEmpty;
                    final imageName = hasImages
                        ? carItem.imagens.first.imagem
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
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              urlFilesController.tryFallbackUrl();
                            });
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          return Center(
                            child: IconLargeDark(
                              icon: IconConstant.directionsCar,
                              height: SizeToken.lg,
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

                    return CarItemVertical(
                      key: ValueKey(carItem?.id ?? index),
                      iconLabelTop: IconConstant.bolt,
                      image: imageWidget,
                      title:
                          '${carItem?.marca ?? ''} ${carItem?.modelo ?? ''} ${carItem?.ano ?? ''}',
                      subtitle: TextConstant.subtitleCarItemVertical(
                        carItem?.tipoCombustivel,
                        carItem?.tipoCaixa,
                      ),
                      labelTop: carItem?.entregaImediata != null
                          ? carItem!.entregaImediata == true
                                ? TextConstant.immediateDelivery
                                : null
                          : null,
                      price: carItem?.valorAluguer != null
                          ? TextConstant.monetaryValue(carItem!.valorAluguer!)
                          : TextConstant.monetaryValue(0.00),
                      labelBottom: isReserved
                          ? LabelTextNeutral(text: TextConstant.reserved)
                          : LabelTextSuccess(text: TextConstant.available),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CarroDetailWidget(
                            id: carItem!.id,
                            data: carItem,
                            reservaAtiva:
                                userController.user?.reservaAtiva ?? false,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: SizeToken.md),
              PageItemWidget(
                totalPages: carController.totalPages,
                currentPage: carController.currentPage,
                onPressed: carController.changePage,
              ),
            ],
          ),
        );
      },
    );
  }
}
