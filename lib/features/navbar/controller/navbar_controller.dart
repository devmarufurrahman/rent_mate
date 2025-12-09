import 'package:get/get.dart';

class NavbarController extends GetxController {
  var currentIndex = 0.obs;

  void changeTab(int index) {
    currentIndex.value = index;
  }

  @override
  void onClose() {
    currentIndex.close();
    super.onClose();
  }
}
