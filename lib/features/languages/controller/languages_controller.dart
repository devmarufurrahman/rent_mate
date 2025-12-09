import 'package:get/get.dart';
import 'package:flutter/material.dart';

class LanguagesController extends GetxController {
  var selectedLanguage = "English".obs;

  final languages = {
    "English": const Locale("en", "US"),
    "Spanish": const Locale("es", "ES"),
    "German": const Locale("de", "DE"),
    "Russian": const Locale("ru", "RU"),
  };

  void saveLanguage() {
    final selectedLocale = languages[selectedLanguage.value];
    if (selectedLocale != null) {
      Get.updateLocale(selectedLocale);
    }

    Get.back();
  }

  @override
  void onClose() {
    selectedLanguage.close();
    super.onClose();
  }
}
