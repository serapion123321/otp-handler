import 'package:otp_package/infrastructure/dto/otp_resp_dto.dart';

abstract class IOTPRepository {
  Future<OTPRespDto> createOTPGenerate(String paramUrl, Map<String, dynamic> paramBody);
  Future<OTPRespDto> createOTPValidation(String paramUrl, Map<String, dynamic> paramBody, String paramApiKeyOTP);
}