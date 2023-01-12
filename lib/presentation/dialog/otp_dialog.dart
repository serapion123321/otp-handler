import 'package:get/get.dart';
import 'package:otp_package/presentation/dialog/otp_loading_dialog.dart';

class OTPDialog {
  static void loading() {
    Get.dialog(
      const OTPLoadingDialog(),
      barrierDismissible: false,
    );
  }
}