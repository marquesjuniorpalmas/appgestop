import 'package:mobx/mobx.dart';
part 'select_input_controller.g.dart';

class SelectInputController = SelectInputControllerBase
    with _$SelectInputController;

abstract class SelectInputControllerBase with Store {
  @observable
  dynamic valueItem;

  @action
  void selectItem(dynamic newValueItem) {
    valueItem = newValueItem;
  }

  @action
  void clear() {
    valueItem = null;
  }
}
