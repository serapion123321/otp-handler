// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otp_resp_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$_OTPRespDto _$$_OTPRespDtoFromJson(Map<String, dynamic> json) =>
    _$_OTPRespDto(
      status: json['status'] as int,
      message: json['message'] as String,
      data: json['data'] ?? null,
    );

Map<String, dynamic> _$$_OTPRespDtoToJson(_$_OTPRespDto instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
