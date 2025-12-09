import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/forgot_password_controller.dart';
import 'dart:math' as math;

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ForgotPasswordController>(
      init: ForgotPasswordController(),
      builder: (controller) {
        return Scaffold(
          body: Stack(
            children: [
              // Animated gradient background
              AnimatedBuilder(
                animation: controller.emailController,
                builder: (context, child) {
                  return Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color.lerp(
                            const Color(0xFF1a1a2e),
                            const Color(0xFF16213e),
                            (math.sin(
                                      controller.emailController.value *
                                          math.pi *
                                          2,
                                    ) +
                                    1) /
                                2,
                          )!,
                          Color.lerp(
                            const Color(0xFF0f3460),
                            const Color(0xFF2e00ff).withValues(alpha: 0.7),
                            (math.sin(
                                      controller.emailController.value *
                                              math.pi *
                                              2 +
                                          2,
                                    ) +
                                    1) /
                                2,
                          )!,
                          Color.lerp(
                            const Color(0xFF6100ff).withValues(alpha: 0.6),
                            const Color(0xFF1a1a2e),
                            (math.sin(
                                      controller.emailController.value *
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

              // Floating orbs for visual depth
              ..._buildFloatingOrbs(controller),

              // Main content
              SafeArea(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Back button
                        GestureDetector(
                          onTap: () => Get.back(),
                          child: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(
                                0xFF89A7FF,
                              ).withValues(alpha: 0.2),
                              border: Border.all(
                                color: const Color(
                                  0xFF89A7FF,
                                ).withValues(alpha: 0.5),
                              ),
                            ),
                            child: const Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),

                        const SizedBox(height: 50),

                        // Header
                        FadeTransition(
                          opacity: Tween<double>(begin: 0, end: 1).animate(
                            CurvedAnimation(
                              parent: controller.emailController,
                              curve: Curves.easeIn,
                            ),
                          ),
                          child: SlideTransition(
                            position:
                                Tween<Offset>(
                                  begin: const Offset(0, 0.3),
                                  end: Offset.zero,
                                ).animate(
                                  CurvedAnimation(
                                    parent: controller.emailController,
                                    curve: Curves.easeOut,
                                  ),
                                ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Forgot Password?',
                                  style: TextStyle(
                                    fontSize: 36,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Container(
                                  height: 3,
                                  width: 60,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFF2e00ff),
                                        Color(0xFF6100ff),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Description
                        FadeTransition(
                          opacity: Tween<double>(begin: 0, end: 1).animate(
                            CurvedAnimation(
                              parent: controller.descController,
                              curve: Curves.easeIn,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(right: 20),
                            child: Text(
                              'Enter your email address and we\'ll send you a link to reset your password.',
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.white.withValues(alpha: 0.8),
                                letterSpacing: 0.3,
                                height: 1.6,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 50),

                        // Email input field
                        FadeTransition(
                          opacity: Tween<double>(begin: 0, end: 1).animate(
                            CurvedAnimation(
                              parent: controller.descController,
                              curve: Curves.easeIn,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(left: 4, bottom: 12),
                                child: Text(
                                  'Email Address',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ),
                              Obx(
                                () => Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: controller.isEmailValid.value
                                          ? const Color(0xFF2e00ff)
                                          : const Color(
                                              0xFF89A7FF,
                                            ).withValues(alpha: 0.3),
                                      width: 2,
                                    ),
                                    color: const Color(
                                      0xFF89A7FF,
                                    ).withValues(alpha: 0.1),
                                  ),
                                  child: TextField(
                                    controller: controller.emailTextController,
                                    focusNode: controller.emailFocusNode,
                                    onChanged: controller.validateEmail,
                                    decoration: InputDecoration(
                                      hintText: 'you@example.com',
                                      hintStyle: TextStyle(
                                        color: Colors.white.withValues(
                                          alpha: 0.5,
                                        ),
                                      ),
                                      border: InputBorder.none,
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 20,
                                            vertical: 18,
                                          ),
                                      suffixIcon: controller.isEmailValid.value
                                          ? const Padding(
                                              padding: EdgeInsets.only(
                                                right: 16,
                                              ),
                                              child: Icon(
                                                Icons.check_circle,
                                                color: Color(0xFF2e00ff),
                                                size: 20,
                                              ),
                                            )
                                          : null,
                                    ),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      letterSpacing: 0.3,
                                    ),
                                    keyboardType: TextInputType.emailAddress,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 40),

                        // Send button
                        FadeTransition(
                          opacity: Tween<double>(begin: 0, end: 1).animate(
                            CurvedAnimation(
                              parent: controller.buttonController,
                              curve: Curves.easeIn,
                            ),
                          ),
                          child: SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: Obx(
                              () => Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF2e00ff),
                                      Color(0xFF6100ff),
                                    ],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(
                                        0xFF2e00ff,
                                      ).withValues(alpha: 0.4),
                                      blurRadius: 20,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: Material(
                                  color: Colors.transparent,
                                  child: InkWell(
                                    onTap:
                                        controller.isEmailValid.value &&
                                            !controller.isLoading.value
                                        ? controller.sendResetEmail
                                        : null,
                                    borderRadius: BorderRadius.circular(16),
                                    child: Center(
                                      child: controller.isLoading.value
                                          ? const SizedBox(
                                              height: 24,
                                              width: 24,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2.5,
                                                valueColor:
                                                    AlwaysStoppedAnimation<
                                                      Color
                                                    >(Colors.white),
                                              ),
                                            )
                                          : const Text(
                                              'Send Reset Link',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w700,
                                                color: Colors.white,
                                                letterSpacing: 0.5,
                                              ),
                                            ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Back to login link
                        Center(
                          child: GestureDetector(
                            onTap: () => Get.back(),
                            child: RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'Remember your password? ',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.white.withValues(
                                        alpha: 0.7,
                                      ),
                                    ),
                                  ),
                                  const TextSpan(
                                    text: 'Login',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF2e00ff),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  List<Widget> _buildFloatingOrbs(ForgotPasswordController controller) {
    return List.generate(6, (index) {
      final angle = (index / 6) * 2 * math.pi;
      final radius = 120.0;

      return Positioned(
        left: MediaQuery.of(Get.context!).size.width / 2 - 20,
        top: MediaQuery.of(Get.context!).size.height / 2 - 20,
        child: Transform.translate(
          offset: Offset(
            radius *
                math.cos(
                  angle + controller.emailController.value * 2 * math.pi,
                ),
            radius *
                math.sin(
                  angle + controller.emailController.value * 2 * math.pi,
                ),
          ),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF89A7FF).withValues(alpha: 0.4),
                  const Color(0xFF6100ff).withValues(alpha: 0.2),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF2e00ff).withValues(alpha: 0.2),
                  blurRadius: 15,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
