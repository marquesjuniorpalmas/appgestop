import 'package:mobx/mobx.dart';
part 'cod_country_phone_controller.g.dart';

class CodCountryPhoneController = CodCountryPhoneControllerBase
    with _$CodCountryPhoneController;

abstract class CodCountryPhoneControllerBase with Store {
  @observable
  String selectedCountryCode = 'PT';

  @action
  void setSelectedCountryCode(String code) {
    selectedCountryCode = code;
  }

  @action
  void resetSelectedCountryCode() {
    selectedCountryCode = 'PT';
  }
}
