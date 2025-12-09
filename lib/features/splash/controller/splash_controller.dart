import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashController extends GetxController with GetTickerProviderStateMixin {
  late AnimationController logoController;
  late Animation<Offset> logoAnimation;
  late AnimationController appNameController;
  late AnimationController descController;
  late AnimationController buttonController;

  @override
  void onInit() {
    super.onInit();

    // Logo up animation
    logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    logoAnimation = Tween<Offset>(
      begin: const Offset(0, 0), // start at center
      end: const Offset(0, -0.4), // move slightly upward
    ).animate(CurvedAnimation(parent: logoController, curve: Curves.easeOut));

    appNameController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    descController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    buttonController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    // Sequence
    Future.delayed(const Duration(seconds: 1), () {
      logoController.forward(); // logo up
    });
    Future.delayed(const Duration(seconds: 2), () {
      appNameController.forward();
    });
    Future.delayed(const Duration(milliseconds: 2500), () {
      descController.forward();
    });
    Future.delayed(const Duration(milliseconds: 3000), () {
      buttonController.forward();
    });
  }

  @override
  void onClose() {
    logoController.dispose();
    appNameController.dispose();
    descController.dispose();
    buttonController.dispose();
    super.onClose();
  }
}
