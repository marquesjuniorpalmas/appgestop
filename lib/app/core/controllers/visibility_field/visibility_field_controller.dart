import 'package:mobx/mobx.dart';
part 'visibility_field_controller.g.dart';

class VisibilityFieldController = VisibilityFieldControllerBase
    with _$VisibilityFieldController;

abstract class VisibilityFieldControllerBase with Store {
  @observable
  bool isVisible = true;

  @action
  void toggleVisibility() {
    isVisible = !isVisible;
  }
}
