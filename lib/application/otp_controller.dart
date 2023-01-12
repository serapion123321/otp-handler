import 'dart:async';
import 'package:get/get.dart';
import 'package:otp_package/application/otp_var.dart';
import 'package:otp_package/infrastructure/otp_repository.dart';
import 'package:otp_package/presentation/dialog/otp_dialog.dart';

class OTPController extends GetxController {
  static late Timer timer;
  
  void createOTPGenerate({
    dynamic loadingState,
    required String apiUrl,
    required String token,
    required String apiKeyOTP,
    required String phoneNumber,
    String? tokenCompanyOTP,
    String? wordOTP,
    dynamic routeDestination,
  }) async {
    Map<String, dynamic> paramBody = {
      "token": token,
      "apiKeyOtp": apiKeyOTP,
      "mobile": phoneNumber,
      "number": true,
      "companyToken": tokenCompanyOTP,
      "type": "Unofficial",
      "message": wordOTP,
      "length": 6,
    };

    OTPVar.respDto = await OTPRepository().createOTPGenerate(apiUrl, paramBody);
    if (OTPVar.respDto.status == 200) {
      loadingState ?? OTPDialog.loading();
      setOTPTimerStart();
      Get.back();
      routeDestination;
    } else {
      Get.back(); 
      // Snackbar.failed(header: 'Gagal!', detail: OTPVar.universalDto.message);
    }

    update();
  }

  void setOTPTimerStart() {
    OTPVar.isOverTime = false;
    OTPVar.seconds = 60;
    timer = Timer.periodic(
      const Duration(seconds: 1),
      (Timer timer) async {
        if (OTPVar.seconds > 0) {
          OTPVar.seconds--;
          update();
        } else {
          timer.cancel();
          OTPVar.isOverTime = true;
          update();
        }
      },
    );
    update();
  }

  void setOTPTimerStop() {
    timer.cancel();
    OTPVar.isOverTime = true;
    OTPVar.seconds = 0;
    update();
  }
}