import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/constants/colors.dart';
import '../controller/splash_controller.dart';

class SplashLoading extends GetView<SplashController> {
  const SplashLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller.textController,
      builder: (context, child) {
        return Opacity(
          opacity: controller.textOpacity.value,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildLoadingDots(),
              const SizedBox(height: 16),
              Text(
                'Your Home, Our Priority',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primary.withOpacity(0.7),
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLoadingDots() {
    return SizedBox(
      width: 60,
      height: 20,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(3, (index) {
          return TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: Duration(milliseconds: 600 + (index * 200)),
            builder: (context, value, child) {
              return Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.secondary.withOpacity(0.4 + (value * 0.6)),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}
