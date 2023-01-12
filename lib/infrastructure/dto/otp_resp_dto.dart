import 'package:freezed_annotation/freezed_annotation.dart';
part 'otp_resp_dto.freezed.dart';
part 'otp_resp_dto.g.dart';

@freezed
class OTPRespDto with _$OTPRespDto {
  factory OTPRespDto({
    required int status,
    required String message,
    @Default(null) dynamic data,
  }) = _OTPRespDto;

  factory OTPRespDto.fromJson(Map<String, Object?> json, Map map) =>
      _$OTPRespDtoFromJson(json);
}
