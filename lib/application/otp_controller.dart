import 'dart:async';

import 'package:get/get.dart';
import 'package:otp_package/application/otp_var.dart';
import 'package:otp_package/infrastructure/dto/response_dto.dart';
import 'package:otp_package/infrastructure/otp_repository.dart';
import 'package:otp_package/presentation/dialog/otp_dialog.dart';

class OTPController extends GetxController {
  static late Timer timer;

  void setOTPTimerStart() {
    OTPVar.isOverTime = false;
    OTPVar.seconds = 180;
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
  // Fungsi untuk generate kode OTP
  Future<OtpResponseDto> createOTPGenerate({
    dynamic loadingState,
    required String apiUrl,
    required String token,
    required String apiKeyOTP,
    required String phoneNumber,
    required String tokenCompanyOTP,
    required String wordOTP,
    String? type,
    String? email,
    int? expirationTime,
    required String accessToken,
  }) async {
    Map<String, dynamic> paramBody = {};
    if(type == "OfficialWhatsapp"){
      /// OTP Taufik
      paramBody = {
        "To": phoneNumber,
        "Type": type,
        "ExpirationTime": expirationTime ?? 120
      };
    } else {
      /// OTP Dian
      paramBody = {
        "token": token,
        "apiKeyOtp": apiKeyOTP,
        "mobile": phoneNumber,
        "number": true,
        "companyToken": tokenCompanyOTP,
        "type": type,
        "message": wordOTP,
        "length": 6,
        "email": email,
        "isBroadcast": false,
      };
    }

    OTPVar.isLoading = true;
    OTPDialog.loading(title: "Loading!", message: "Sedang proses meminta \nkode OTP");

    OTPVar.respGenerateDto = await OTPRepository().createOTPGenerate(apiUrl, accessToken, paramBody);
    if (OTPVar.respGenerateDto.status == 200) {
      Get.back();
      setOTPTimerStart();
      OTPVar.isLoading = false;
    } else {
      Get.back();
      OTPVar.isLoading = false;
    }
    return OTPVar.respGenerateDto;
  }
  // Fungsi untuk validasi kode OTP
  Future<OtpResponseDto> createOTPValidation({
    required String apiUrl,
    required String otpCode,
    required String phoneNumber,
    required String guid,
    required String apiKeyOTP,
    String? email,
    String? id,
    required String type,
    required String accessToken,
  }) async {

    Map<String, dynamic> paramBody = {};
    OTPVar.isLoading = true;
    OTPDialog.loading(title: "Validasi OTP", message: "Sedang proses validasi \nkode OTP");

    if(type == "whatsapp"){
      paramBody = {
        "Id": id,
        "Code": otpCode
      };
    } else {
      paramBody = {
        "mobile": phoneNumber,
        "otp": otpCode,
        "guid": guid
      };
    }

    OTPVar.respValidateDto = await OTPRepository().createOTPValidation(apiUrl, paramBody, apiKeyOTP, type, accessToken);
    if (OTPVar.respValidateDto.status == 200) {
      setOTPTimerStop();
      Get.back();
      OTPVar.isLoading = false;
    } else {
      Get.back();
      OTPVar.isLoading = false;
    }
    return OTPVar.respValidateDto;
  }
}