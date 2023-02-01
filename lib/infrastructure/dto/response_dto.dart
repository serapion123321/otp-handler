import 'package:freezed_annotation/freezed_annotation.dart';
part 'response_dto.freezed.dart';
part 'response_dto.g.dart';

@freezed
class OtpResponseDto with _$OtpResponseDto {
  const factory OtpResponseDto({
    required int status,
    required String message,
    @Default(null) dynamic data,
  }) = _OtpResponseDto;

  factory OtpResponseDto.fromJson(Map<String, Object?> json, Map map) => _$OtpResponseDtoFromJson(json);
}