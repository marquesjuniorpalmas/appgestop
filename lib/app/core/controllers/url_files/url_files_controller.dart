import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:mobx/mobx.dart';
part 'url_files_controller.g.dart';

class UrlFilesController = UrlFilesControllerBase with _$UrlFilesController;

abstract class UrlFilesControllerBase with Store {
 @observable
  String currentUrl = ApiBackend.baseWebAppAdmin;

  @observable
  bool isUsingFallback = false;

  @action
  void tryFallbackUrl() {
    if (!isUsingFallback) {
      isUsingFallback = true;
      currentUrl = ApiBackend.baseWebAppOld;
    }
  }

  @action
  void reset() {
    currentUrl = ApiBackend.baseWebAppAdmin;
    isUsingFallback = false;
  }
}