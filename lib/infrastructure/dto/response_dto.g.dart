// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$_OtpResponseDto _$$_OtpResponseDtoFromJson(Map<String, dynamic> json) =>
    _$_OtpResponseDto(
      status: json['status'] as int,
      message: json['message'] as String,
      data: json['data'] ?? null,
    );

Map<String, dynamic> _$$_OtpResponseDtoToJson(_$_OtpResponseDto instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
