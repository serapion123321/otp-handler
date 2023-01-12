import 'package:otp_package/infrastructure/dto/otp_resp_dto.dart';

class OTPVar {
  static OTPRespDto respDto = OTPRespDto(status: 0, message: '');
  static bool isOverTime = true;
  static bool isLoading = false;
  static int maxSeconds = 60;
  static int seconds = 60;
}