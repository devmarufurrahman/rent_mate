import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/common/styles/global_text_style.dart';
import '../../../../core/common/widgets/custom_button.dart';
import '../../../../core/common/widgets/custom_textfield.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/constants/image_path.dart';
import '../../../../routes/app_routes.dart';
import '../controller/login_controller.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(gradient: AppColors.linearGradient),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const SizedBox(height: 80),

                // Logo
                Image.asset(ImagePath.logo, width: 80, height: 80),
                const SizedBox(height: 20),

                Text(
                  "Good to See You Again",
                  style: getTextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "Pick up where your calm moments left off",
                  style: getTextStyle(fontSize: 14, color: Colors.black54),
                ),

                const SizedBox(height: 30),

                // White card container
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: .1),
                        blurRadius: 10,
                        spreadRadius: 2,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Email field
                      Text(
                        "Email",
                        style: getTextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      CustomTextField(
                        hintText: "Enter your email",
                        controller: controller.emailController,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        "Password",
                        style: getTextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Password field
                      CustomTextField(
                        hintText: "Enter your password",
                        isPassword: true,
                        controller: controller.passwordController,
                      ),
                      const SizedBox(height: 10),

                      // Remember me + Forgot password
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Obx(
                            () => Row(
                              children: [
                                Checkbox(
                                  value: controller.rememberMe.value,
                                  onChanged: (_) =>
                                      controller.toggleRememberMe(),
                                  side: const BorderSide(
                                    color: Colors.black87,
                                    width: 1.5,
                                  ),
                                  activeColor: AppColors.primary,
                                  visualDensity: VisualDensity.compact,
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),

                                const Text("Remember me"),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              // Get.to(ForgotPasswordScreen());
                            },
                            child: Text(
                              "Forgot Password ?",
                              style: getTextStyle(color: AppColors.accent),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // Login button
                      CustomButton(text: "Log In", onPressed: controller.login),
                      const SizedBox(height: 20),

                      // Divider
                      const Row(
                        children: [
                          Expanded(child: Divider(thickness: 1)),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Text("Or login with"),
                          ),
                          Expanded(child: Divider(thickness: 1)),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Signup text
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don’t have an account? ",
                            style: getTextStyle(fontSize: 12),
                          ),
                          GestureDetector(
                            onTap: () {
                              // Navigate to signup screen
                              Get.toNamed(AppRoute.signUp);
                            },
                            child: Text(
                              "Sign Up",
                              style: getTextStyle(
                                fontSize: 12,
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
