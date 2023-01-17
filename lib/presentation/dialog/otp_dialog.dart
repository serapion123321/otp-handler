import 'package:get/get.dart';
import 'package:otp_package/presentation/dialog/otp_failed_dialog.dart';
import 'package:otp_package/presentation/dialog/otp_loading_dialog.dart';

class OTPDialog {
  static void loading({required String title, required String message}) {
    Get.dialog(
      OTPLoadingDialog(title: title, message: message),
      barrierDismissible: false,
    );
  }
  static void failed({required String title, required String message, required Function()? onPressed}) {
    Get.dialog(
      OTPFailedDialog(title: title, message: message, onPressed: onPressed),
      barrierDismissible: false,
    );
  }
}