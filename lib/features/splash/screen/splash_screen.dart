import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/splash_controller.dart';
import '../widgets/splash_background.dart';
import '../widgets/splash_loading.dart';
import '../widgets/splash_logo.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashController>(
      init: SplashController(),
      builder: (controller) {
        return Scaffold(
          body: Stack(
            children: [
              // Animated gradient background
              const SplashBackground(),

              // Main content
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo with animations
                    const SplashLogo(),

                    const SizedBox(height: 60),

                    // Loading indicator and tagline
                    const SplashLoading(),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
