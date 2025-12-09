import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/common/widgets/custom_button.dart';
import '../../../core/utils/constants/image_path.dart';
import '../../../routes/app_routes.dart';
import '../controller/splash_controller.dart';
import 'dart:math' as math;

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
              AnimatedBuilder(
                animation: controller.logoController,
                builder: (context, child) {
                  return Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color.lerp(
                            Color.fromARGB(255, 45, 101, 191),
                            Color.fromARGB(255, 77, 136, 255),
                            (math.sin(
                                      controller.logoController.value *
                                          math.pi *
                                          2,
                                    ) +
                                    1) /
                                2,
                          )!,
                          Color.lerp(
                            Color.fromARGB(255, 45, 101, 191),
                            Color.fromARGB(255, 77, 136, 255),
                            (math.sin(
                                      controller.logoController.value *
                                              math.pi *
                                              2 +
                                          2,
                                    ) +
                                    1) /
                                2,
                          )!,
                          Color.lerp(
                            Color.fromARGB(255, 45, 101, 191),
                            Color.fromARGB(255, 77, 136, 255),
                            (math.sin(
                                      controller.logoController.value *
                                              math.pi *
                                              2 +
                                          4,
                                    ) +
                                    1) /
                                2,
                          )!,
                        ],
                      ),
                    ),
                  );
                },
              ),

              // ..._buildFloatingOrbs(controller),
              Center(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Logo with scale and rotate animation
                      SlideTransition(
                        position:
                            Tween<Offset>(
                              begin: const Offset(0, 0.5),
                              end: Offset.zero,
                            ).animate(
                              CurvedAnimation(
                                parent: controller.logoController,
                                curve: Curves.elasticOut,
                              ),
                            ),
                        child: ScaleTransition(
                          scale: Tween<double>(begin: 0.3, end: 1.0).animate(
                            CurvedAnimation(
                              parent: controller.logoController,
                              curve: Curves.elasticOut,
                            ),
                          ),
                          child: Container(
                            width: 140,
                            height: 140,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(
                                    0xFF00D4FF,
                                  ).withValues(alpha: 0.4),
                                  blurRadius: 40,
                                  spreadRadius: 10,
                                ),
                                BoxShadow(
                                  color: const Color(
                                    0xFF7C3AED,
                                  ).withValues(alpha: 0.3),
                                  blurRadius: 30,
                                  spreadRadius: 5,
                                ),
                              ],
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [Color(0xFF00D4FF), Color(0xFF7C3AED)],
                              ),
                            ),
                            child: Center(
                              child: Image.asset(ImagePath.logo, width: 300),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 50),

                      // Title with fade and slide
                      FadeTransition(
                        opacity: Tween<double>(begin: 0, end: 1).animate(
                          CurvedAnimation(
                            parent: controller.appNameController,
                            curve: Curves.easeIn,
                          ),
                        ),
                        child: SlideTransition(
                          position:
                              Tween<Offset>(
                                begin: const Offset(0, 0.4),
                                end: Offset.zero,
                              ).animate(
                                CurvedAnimation(
                                  parent: controller.appNameController,
                                  curve: Curves.easeOut,
                                ),
                              ),
                          child: Column(
                            children: [
                              const Text(
                                'Adaptix Meditation',
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                  letterSpacing: 1.5,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 16),
                              Container(
                                height: 3,
                                width: 80,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF00D4FF),
                                      Color(0xFF7C3AED),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Description text
                      FadeTransition(
                        opacity: Tween<double>(begin: 0, end: 1).animate(
                          CurvedAnimation(
                            parent: controller.descController,
                            curve: Curves.easeIn,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 32),
                          child: Text(
                            'Unwind your mind. Restore your soul. Sleep in serenity.',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                              letterSpacing: 0.5,
                              height: 1.6,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),

                      const SizedBox(height: 70),

                      // Loading indicator
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: FadeTransition(
                          opacity: controller.buttonController,
                          child: CustomButton(
                            text: "Start Your Peaceful Path",
                            onPressed: () {
                              Get.toNamed(AppRoute.login);
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
