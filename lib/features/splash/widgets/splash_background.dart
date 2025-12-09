import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/constants/colors.dart';
import '../controller/splash_controller.dart';

class SplashBackground extends GetView<SplashController> {
  const SplashBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller.backgroundController,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.white,
                Colors.white.withOpacity(0.95),
                const Color(0xFFFCE4EC).withOpacity(
                  0.3 + (controller.backgroundAnimation.value * 0.4),
                ),
                AppColors.primary.withOpacity(
                  0.4 + (controller.backgroundAnimation.value * 0.4),
                ),
              ],
              stops: const [0.0, 0.3, 0.6, 1.0],
            ),
          ),
        );
      },
    );
  }
}
