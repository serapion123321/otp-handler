import 'package:otp_package/infrastructure/dto/response_dto.dart';

class OTPVar {
  static ResponseDto respDto = ResponseDto(status: 0, message: '');
  static bool isOverTime = true;
  static bool isLoading = false;
  static int maxSeconds = 60;
  static int seconds = 60;
}