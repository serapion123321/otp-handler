import 'dart:convert';
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:otp_package/domain/i_otp_repository.dart';
import 'package:otp_package/infrastructure/dto/response_dto.dart';

class OTPRepository implements IOTPRepository {
  @override
  Future<OtpResponseDto> createOTPGenerate(String paramUrl, String accessToken, Map<String, dynamic> paramBody) {
    if(paramBody['Type'] == 'OfficialWhatsapp'){
      /// OTP Taufik
      return Dio().post(
          paramUrl,
          data: paramBody,
          options: Options(
            headers: {
              "Authorization": "Bearer $accessToken",
            },
          )
      ).then((value) async {
        return OtpResponseDto(status: value.statusCode!, message: value.data['Detail'] ?? '', data: value.data);
      }).onError((DioError e, stackTrace) async {
        try{
          if(e.response?.statusCode == 429 || e.response?.statusCode == 428){
            return OtpResponseDto(status: e.response?.statusCode ?? 0, message: "Permintaan OTP bisa dilakukan kembali setelah 3 menit", data: null);
          } else {
            return OtpResponseDto(status: e.response?.statusCode ?? 0, message: e.response?.data['Detail'] ?? "Sedang terjadi kendala, mohon coba lagi", data: null);
          }
        } catch(er){
          log(er.toString());
          return OtpResponseDto(status: 0, message: "Sedang terjadi kendala, mohon coba lagi", data: null);
        }
      });
    } else {
      /// OTP Dian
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
        return OtpResponseDto(status: value.statusCode!, message: value.data['detail'] ?? '', data: value.data);
      }).onError((DioError e, stackTrace) async {
        try{
          return OtpResponseDto(status: e.response?.statusCode ?? 0, message: e.response?.data['Detail'] ?? "Sedang terjadi kendala, mohon coba lagi", data: null);
        } catch(er){
          log(er.toString());
          return OtpResponseDto(status: 0, message: "Sedang terjadi kendala, mohon coba lagi", data: null);
        }
      });
    }
  }
  
  @override
  Future<OtpResponseDto> createOTPValidation(String paramUrl, Map<String, dynamic> paramBody, String paramApiKeyOTP, String type, String accessToken) async {
    if(type == 'whatsapp'){
      return Dio().put(
          paramUrl,
          data: paramBody,
          options: Options(
            headers: {
              "Authorization": "Bearer $accessToken",
            },
          )
      ).then((value) async {
        return OtpResponseDto(status: value.statusCode!, message: value.data['Detail'] ?? '', data: value.data);
      }).onError((DioError e, stackTrace) async {
        try{
          return OtpResponseDto(status: e.response?.statusCode ?? 0, message: e.response?.data['Detail'] ?? "Sedang terjadi kendala, mohon coba lagi", data: null);
        } catch(er){
          log(er.toString());
          return OtpResponseDto(status: 0, message: "Sedang terjadi kendala, mohon coba lagi", data: null);
        }
      });
    } else {
      return Dio().post(
          paramUrl,
          data: paramBody,
          options: Options(
              headers: {
                "content-type": "application/json",
                "Authorization": "Basic ${base64.encode(utf8.encode('hjex2:$paramApiKeyOTP'))}",
                "Accept": "/"
              }
          )
      ).then((value) async {
        return OtpResponseDto(status: value.statusCode!, message: value.data['detail'] ?? '', data: value.data);
      }).onError((DioError e, stackTrace) async {
        try{
          return OtpResponseDto(status: e.response?.statusCode ?? 0, message: e.response?.data['Detail'] ?? "Sedang terjadi kendala, mohon coba lagi", data: null);
        } catch(er){
          log(er.toString());
          return OtpResponseDto(status: 0, message: "Sedang terjadi kendala, mohon coba lagi", data: null);
        }
      });
    }

  }
  
}