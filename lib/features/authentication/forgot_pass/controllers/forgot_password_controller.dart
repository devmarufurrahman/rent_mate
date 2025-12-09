import 'package:get/get.dart';
import 'package:flutter/material.dart';

class ForgotPasswordController extends GetxController
    with GetTickerProviderStateMixin {
  late AnimationController emailController;
  late AnimationController descController;
  late AnimationController buttonController;

  final emailFocusNode = FocusNode();
  final emailTextController = TextEditingController();

  var isEmailValid = false.obs;
  var isLoading = false.obs;
  var isEmailSent = false.obs;

  @override
  void onInit() {
    super.onInit();
    emailController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    descController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    buttonController = AnimationController(
      duration: const Duration(milliseconds: 1400),
      vsync: this,
    );

    Future.delayed(const Duration(milliseconds: 300), () {
      emailController.forward();
    });
    Future.delayed(const Duration(milliseconds: 500), () {
      descController.forward();
    });
    Future.delayed(const Duration(milliseconds: 700), () {
      buttonController.forward();
    });
  }

  void validateEmail(String email) {
    isEmailValid.value = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(email);
  }

  Future<void> sendResetEmail() async {
    if (!isEmailValid.value) return;

    isLoading.value = true;
    try {
      await Future.delayed(const Duration(seconds: 2));
      isEmailSent.value = true;
      isLoading.value = false;
      Get.snackbar(
        'Success',
        'Password reset link sent to ${emailTextController.text}',
        backgroundColor: const Color(0xFF2e00ff).withValues(alpha: 0.8),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      isLoading.value = false;
      Get.snackbar(
        'Error',
        'Failed to send reset email',
        backgroundColor: Colors.red.withValues(alpha: 0.8),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    descController.dispose();
    buttonController.dispose();
    emailTextController.dispose();
    emailFocusNode.dispose();
    super.onClose();
  }
}
