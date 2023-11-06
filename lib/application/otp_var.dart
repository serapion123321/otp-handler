import 'package:otp_package/infrastructure/dto/response_dto.dart';

class OTPVar {
  static OtpResponseDto respGenerateDto = OtpResponseDto(status: 0, message: '');
  static OtpResponseDto respValidateDto = OtpResponseDto(status: 0, message: '');
  static bool isOverTime = true;
  static bool isLoading = true;
  static int seconds = 130;
}