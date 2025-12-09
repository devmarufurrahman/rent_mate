import 'package:get/get.dart';
import 'package:flutter/material.dart';

class SplashController extends GetxController with GetTickerProviderStateMixin {
  late AnimationController logoController;
  late AnimationController textController;
  late AnimationController backgroundController;

  late Animation<double> logoScale;
  late Animation<double> logoOpacity;
  late Animation<Offset> roofSlide;
  late Animation<double> textOpacity;
  late Animation<double> backgroundAnimation;

  @override
  void onInit() {
    super.onInit();
    _initAnimations();
    _startAnimations();
  }

  void _initAnimations() {
    logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    backgroundController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    logoScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: logoController,
        curve: const Interval(0.0, 0.6, curve: Curves.elasticOut),
      ),
    );

    logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: logoController,
        curve: const Interval(0.0, 0.4, curve: Curves.easeIn),
      ),
    );

    roofSlide = Tween<Offset>(begin: const Offset(0, -1), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: logoController,
            curve: const Interval(0.3, 0.8, curve: Curves.easeOutBack),
          ),
        );

    textOpacity = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: textController, curve: Curves.easeIn));

    backgroundAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: backgroundController, curve: Curves.easeInOut),
    );
  }

  void _startAnimations() async {
    backgroundController.forward();
    await Future.delayed(const Duration(milliseconds: 300));
    logoController.forward();
    await Future.delayed(const Duration(milliseconds: 600));
    textController.forward();

    await Future.delayed(const Duration(seconds: 2));
    _navigateToHome();
  }

  void _navigateToHome() {
    Get.offAllNamed('/home');
  }

  @override
  void onClose() {
    logoController.dispose();
    textController.dispose();
    backgroundController.dispose();
    super.onClose();
  }
}
