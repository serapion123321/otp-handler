import 'package:otp_package/infrastructure/dto/response_dto.dart';

abstract class IOTPRepository {
  Future<OtpResponseDto> createOTPGenerate(String paramUrl, String accessToken, Map<String, dynamic> paramBody);
  Future<OtpResponseDto> createOTPValidation(String paramUrl, Map<String, dynamic> paramBody, String paramApiKeyOTP, String type, String accessToken);
}