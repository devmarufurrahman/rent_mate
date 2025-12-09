import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../routes/app_routes.dart';

class SignUpController extends GetxController {
  // Text controllers
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // Selected dropdown values
  var selectedFocus = "".obs;
  var selectedExperience = "".obs;

  // Dropdown options (fetched from backend or API)
  var focusOptions = <String>[].obs;
  var experienceOptions = <String>[].obs;

  // Signup logic
  void createAccount() {
    // final name = fullNameController.text.trim();
    // final email = emailController.text.trim();
    // final password = passwordController.text.trim();

    // if (name.isEmpty || email.isEmpty || password.isEmpty) {
    //   Get.snackbar("Error", "All fields are required");
    //   return;
    // }

    // else {
    // Simulate network delay

    Get.toNamed(AppRoute.verification);
    Get.snackbar("Success", "Account created successfully!");

    // }
  }

  // Google signup
  void signUpWithGoogle() {
    Get.snackbar("Google", "Google signup clicked");
  }

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
