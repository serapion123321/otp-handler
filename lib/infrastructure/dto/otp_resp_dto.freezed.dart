// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'otp_resp_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

OTPRespDto _$OTPRespDtoFromJson(Map<String, dynamic> json) {
  return _OTPRespDto.fromJson(json);
}

/// @nodoc
mixin _$OTPRespDto {
  int get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  dynamic get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OTPRespDtoCopyWith<OTPRespDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OTPRespDtoCopyWith<$Res> {
  factory $OTPRespDtoCopyWith(
          OTPRespDto value, $Res Function(OTPRespDto) then) =
      _$OTPRespDtoCopyWithImpl<$Res, OTPRespDto>;
  @useResult
  $Res call({int status, String message, dynamic data});
}

/// @nodoc
class _$OTPRespDtoCopyWithImpl<$Res, $Val extends OTPRespDto>
    implements $OTPRespDtoCopyWith<$Res> {
  _$OTPRespDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? data = freezed,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_OTPRespDtoCopyWith<$Res>
    implements $OTPRespDtoCopyWith<$Res> {
  factory _$$_OTPRespDtoCopyWith(
          _$_OTPRespDto value, $Res Function(_$_OTPRespDto) then) =
      __$$_OTPRespDtoCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int status, String message, dynamic data});
}

/// @nodoc
class __$$_OTPRespDtoCopyWithImpl<$Res>
    extends _$OTPRespDtoCopyWithImpl<$Res, _$_OTPRespDto>
    implements _$$_OTPRespDtoCopyWith<$Res> {
  __$$_OTPRespDtoCopyWithImpl(
      _$_OTPRespDto _value, $Res Function(_$_OTPRespDto) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? data = freezed,
  }) {
    return _then(_$_OTPRespDto(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_OTPRespDto implements _OTPRespDto {
  _$_OTPRespDto(
      {required this.status, required this.message, this.data = null});

  factory _$_OTPRespDto.fromJson(Map<String, dynamic> json) =>
      _$$_OTPRespDtoFromJson(json);

  @override
  final int status;
  @override
  final String message;
  @override
  @JsonKey()
  final dynamic data;

  @override
  String toString() {
    return 'OTPRespDto(status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_OTPRespDto &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, status, message, const DeepCollectionEquality().hash(data));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_OTPRespDtoCopyWith<_$_OTPRespDto> get copyWith =>
      __$$_OTPRespDtoCopyWithImpl<_$_OTPRespDto>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_OTPRespDtoToJson(
      this,
    );
  }
}

abstract class _OTPRespDto implements OTPRespDto {
  factory _OTPRespDto(
      {required final int status,
      required final String message,
      final dynamic data}) = _$_OTPRespDto;

  factory _OTPRespDto.fromJson(Map<String, dynamic> json) =
      _$_OTPRespDto.fromJson;

  @override
  int get status;
  @override
  String get message;
  @override
  dynamic get data;
  @override
  @JsonKey(ignore: true)
  _$$_OTPRespDtoCopyWith<_$_OTPRespDto> get copyWith =>
      throw _privateConstructorUsedError;
}
