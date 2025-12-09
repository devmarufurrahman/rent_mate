import 'package:get/get.dart';
import '../../../../routes/app_routes.dart';
import '../widget/success_dialog.dart';

class VerificationController extends GetxController {
  var otpCode = "".obs;

  void verifyCode() {
    if (otpCode.value.length < 4) {
      Get.snackbar("Error", "Please enter the 4-digit code");
      return;
    }

    Get.dialog(
      SuccessDialog(
        title: "Verification Successful!",
        message:
            "Welcome to Serenity! Get ready to begin your mindfulness journey.",
        onContinue: () {
          Get.back(); // close dialog
          Get.offAllNamed(AppRoute.login); // navigate to login
        },
      ),
      barrierDismissible: false,
    );
  }

  void resendCode() {
    Get.snackbar("OTP", "Verification code resent!");
  }

  @override
  void onClose() {
    otpCode.close();
    super.onClose();
  }
}
