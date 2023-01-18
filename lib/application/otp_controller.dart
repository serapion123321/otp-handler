import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:otp_package/application/otp_var.dart';
import 'package:otp_package/infrastructure/dto/response_dto.dart';
import 'package:otp_package/infrastructure/otp_repository.dart';
import 'package:otp_package/presentation/dialog/otp_dialog.dart';
import 'package:otp_package/presentation/snackbar/snackbar.dart';

class OTPController extends GetxController {
  static late Timer timer;

  // void setOTPTimerStart() {
  //   OTPVar.seconds = 60;
  //   update();
  // }

  // void setOTPTimerStop() {
  //   OTPVar.seconds = 0;
  //   update();
  // }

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
  // Fungsi untuk generate kode OTP
  void createOTPGenerate({
    dynamic loadingState,
    required String apiUrl,
    required String token,
    required String apiKeyOTP,
    required String phoneNumber,
    String? tokenCompanyOTP,
    String? wordOTP,
    dynamic setRoute,
    int failedCloseTimes = 1,
    String? failedType = 'snackbar',
    Color? failedTypeColor,
    dynamic failedDestination,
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
    if (loadingState == null) {
      OTPDialog.loading(title: "Loading!", message: "Sedang proses meminta \nkode OTP");
    } else {
      loadingState;
    }

    OTPVar.respGenerateDto = await OTPRepository().createOTPGenerate(apiUrl, paramBody);
    if (OTPVar.respGenerateDto.status == 200) {
      Get.back();
      setOTPTimerStart();
      setRoute;
    } else {
      if (failedType == 'snackbar') {
        Get.close(failedCloseTimes);
        Snackbar.failed(title: "Gagal!", message: OTPVar.respGenerateDto.message, color: failedTypeColor);
      } else {
        Get.back();
        OTPDialog.failed(title: "Gagal!", message: OTPVar.respGenerateDto.message, onPressed: () => Get.close(failedCloseTimes));
      };
    }

    update();
  }
  // Fungsi untuk validasi kode OTP
  Future<ResponseDto> createOTPValidation({
    required String apiUrl,
    required String otpCode,
    required String phoneNumber,
    required String guid,
    required String apiKeyOTP,
  }) async {
    OTPVar.isLoading = true;
    OTPDialog.loading(title: "Validasi OTP", message: "Sedang proses validasi \nkode OTP");
    
    Map<String, dynamic> paramBody = {
      "mobile": phoneNumber,
      "otp": otpCode,
      "guid": guid
    };

    var result = await OTPRepository().createOTPValidation(apiUrl, paramBody, apiKeyOTP);
    if (result.status == 200) {
      setOTPTimerStop();
      Get.back();
      OTPVar.isLoading = false;
    } else {
      Get.back();
      OTPVar.isLoading = false;
    }
    return result;
  }
  // void createOTPValidation({
  //   required String apiUrl,
  //   required String otpCode,
  //   required String phoneNumber,
  //   required String guid,
  //   required String apiKeyOTP,
  //   String? setRoute,
  //   Map<String, String>? setRouteParameters,
  //   GetxController? onVoid,
  //   int failedCloseTimes = 1,
  //   String? failedType = 'snackbar',
  //   Color? failedTypeColor,
  //   dynamic failedDestination,
  // }) async {
  //   OTPVar.isLoading = true;
  //   OTPDialog.loading(title: "Validasi OTP", message: "Sedang proses validasi \nkode OTP");
    
  //   Map<String, dynamic> paramBody = {
  //     "mobile": phoneNumber,
  //     "otp": otpCode,
  //     "guid": guid
  //   };

  //   var result = await OTPRepository().createOTPValidation(apiUrl, paramBody, apiKeyOTP);
  //   if (result.status == 200) {
  //     setOTPTimerStop();
  //     Future.delayed(Duration(seconds: 1), () {
  //       Get.back();
  //       OTPVar.isLoading = false;
  //       if (setRoute != null) {
  //         Get.offNamed(setRoute, parameters: setRouteParameters);
  //       }
  //       onVoid;
  //     });
  //   } else {
  //     if (failedType == 'snackbar') {
  //       Get.close(failedCloseTimes);
  //       Snackbar.failed(title: "Gagal!", message: result.message, color: failedTypeColor);
  //     } else {
  //       Get.back();
  //       OTPDialog.failed(title: "Gagal!", message: result.message, onPressed: () => Get.close(failedCloseTimes));
  //     };
  //     OTPVar.isLoading = false;
  //   }
  // }
}