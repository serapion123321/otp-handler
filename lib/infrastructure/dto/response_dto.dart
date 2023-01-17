import 'package:freezed_annotation/freezed_annotation.dart';
part 'response_dto.freezed.dart';
part 'response_dto.g.dart';

@freezed
class ResponseDto with _$ResponseDto {
  const factory ResponseDto({
    required int status,
    required String message,
    @Default(null) dynamic data,
  }) = _ResponseDto;

  factory ResponseDto.fromJson(Map<String, Object?> json, Map map) => _$ResponseDtoFromJson(json);
}