import 'package:carousel_slider/carousel_slider.dart';
import 'package:mobx/mobx.dart';
part 'home_banner_controller.g.dart';

class HomeBannerController = HomeBannerControllerBase
    with _$HomeBannerController;

abstract class HomeBannerControllerBase with Store {
  @observable
  int currentIndex = 0;
  final CarouselSliderController carouselController =
      CarouselSliderController();
  @action
  void setCurrentIndex(int index) {
    currentIndex = index;
  }
}
