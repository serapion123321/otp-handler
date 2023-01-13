import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:otp_package/domain/i_otp_repository.dart';
import 'package:otp_package/infrastructure/dto/otp_resp_dto.dart';

class OTPRepository implements IOTPRepository {
  @override
  Future<OTPRespDto> createOTPGenerate(String paramUrl, Map<String, dynamic> paramBody) {
    return Dio().post(
      paramUrl,
      data: paramBody,
      options: Options(
        headers: {
          "content-type": "application/json",
          "Authorization": "Basic ${base64.encode(utf8.encode('hjex2:${paramBody["apiKeyOtp"]}'))}",
          "Accept": "/"
        }
      )
    ).then((value) async {
      return OTPRespDto(status: value.statusCode!, message: value.data['detail'] ?? '', data: value.data);
    }).onError((DioError e, stackTrace) async {
      return OTPRespDto(status: e.response!.statusCode!, message: e.response!.data['detail'] ?? "Masalah tidak diketahui", data: null);
    });
  }
  
  @override
  Future<OTPRespDto> createOTPValidation(String paramUrl, Map<String, dynamic> paramBody, String paramApiKeyOTP) async {
    return Dio().post(
      paramUrl,
      data: paramBody,
      options: Options(
        headers: {
          "content-type": "application/json",
          "Authorization": "Basic ${base64.encode(utf8.encode('hjex2:${paramBody["apiKeyOtp"]}'))}",
          "Accept": "/"
        }
      )
    ).then((value) async {
      return OTPRespDto(status: value.statusCode!, message: value.data['detail'] ?? '', data: value.data);
    }).onError((DioError e, stackTrace) async {
      return OTPRespDto(status: e.response!.statusCode!, message: e.response!.data['detail'] ?? "Masalah tidak diketahui", data: null);
    });
  }
  
}