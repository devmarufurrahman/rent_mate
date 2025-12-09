import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/constants/icon_path.dart';
import '../../home/screen/home_screen.dart';
import '../controller/navbar_controller.dart';
import '../widget/navbar_items.dart';

class NavbarScreen extends StatelessWidget {
  NavbarScreen({super.key});

  final NavbarController controller = Get.put(NavbarController());

  final pages = [HomeScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => pages[controller.currentIndex.value]),
      bottomNavigationBar: Obx(
        () => Container(
          height: 102,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
          ),
          padding: const EdgeInsets.fromLTRB(30, 10, 30, 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              NavbarItems(
                iconPath: IconPath.home,
                selected: controller.currentIndex.value == 0,
                onTap: () => controller.changeTab(0),
              ),
              NavbarItems(
                iconPath: IconPath.meditation,
                selected: controller.currentIndex.value == 1,
                onTap: () => controller.changeTab(1),
              ),
              NavbarItems(
                iconPath: IconPath.music,
                selected: controller.currentIndex.value == 2,
                onTap: () => controller.changeTab(2),
              ),
              NavbarItems(
                iconPath: IconPath.profile,
                selected: controller.currentIndex.value == 3,
                onTap: () => controller.changeTab(3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
