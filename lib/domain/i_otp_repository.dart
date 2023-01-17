import 'package:otp_package/infrastructure/dto/response_dto.dart';

abstract class IOTPRepository {
  Future<ResponseDto> createOTPGenerate(String paramUrl, Map<String, dynamic> paramBody);
  Future<ResponseDto> createOTPValidation(String paramUrl, Map<String, dynamic> paramBody, String paramApiKeyOTP);
}