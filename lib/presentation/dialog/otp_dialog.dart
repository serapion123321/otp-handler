import 'package:get/get.dart';
import 'package:otp_package/presentation/dialog/otp_loading_dialog.dart';

class OTPDialog {
  static void loading({required String title, required String message}) {
    Get.dialog(
      OTPLoadingDialog(title: title, message: message),
      barrierDismissible: false,
    );
  }
}