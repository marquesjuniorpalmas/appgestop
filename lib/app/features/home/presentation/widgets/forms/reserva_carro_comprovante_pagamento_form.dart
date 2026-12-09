// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/features/home/presentation/controller/reserva_carro/reserva_carro_controller.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';
import 'package:gestop/app/core/controllers/upload/local_upload_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';

class ReservaCarroComprovantePagamentoForm extends StatelessWidget {
  ReservaCarroComprovantePagamentoForm({super.key});

  final localUploadController = Injector.get<LocalUploadController>();
  final reservaCarroController = Injector.get<ReservaCarroController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: SizeToken.lg,
      children: [
        Observer(
          builder: (context) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: SizeToken.sm,
              children: [
                InputUploadMedia(
                  nameSelectFile: TextConstant.fileSelected,
                  onTapClose: () => localUploadController.removeMedia(),
                  iconClose: IconConstant.close,
                  file: localUploadController.selectedFile,
                  fileName: localUploadController.fileName,
                  onTap: () {
                    showCustomModalBottomSheet(
                      context: context,
                      builder: (context) => ModalSheet(
                        cancelText: TextConstant.openCamera,
                        continueText: TextConstant.openFiles,
                        alternativeText: TextConstant.openLibrary,
                        iconBannerLeft: IconConstant.photoCamera,
                        iconBannerRigth: IconConstant.folder,
                        iconBannerCenter: IconConstant.photoLibrary,
                        cancelOnTap: () {
                          localUploadController.pickImageFromCamera();
                          context.pop();
                        },
                        alternativeOnTap: () {
                          localUploadController.pickImageFromGallery();
                          context.pop();
                        },
                        continueOnTap: () {
                          localUploadController.uploadMedia();
                          context.pop();
                        },
                      ),
                    );
                  },
                  labelText: TextConstant.fileFieldTitle,
                  hintText: TextConstant.uploadMedia,
                  subHintText: TextConstant.acceptedFileFormats,
                  iconImageUpload: ImageConstant.cameraFront,
                  isPdf: localUploadController.isPdf,
                ),
                if (!localUploadController.isSizeValid)
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: TextConstant.maxSizeFile,
                          style: Style.l6(color: ColorToken.danger),
                        ),
                      ],
                    ),
                  ),
                if (localUploadController.isClicked)
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: TextConstant.fieldError,
                          style: Style.l6(color: ColorToken.danger),
                        ),
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
