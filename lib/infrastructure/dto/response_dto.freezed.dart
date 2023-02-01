// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

OtpResponseDto _$OtpResponseDtoFromJson(Map<String, dynamic> json) {
  return _OtpResponseDto.fromJson(json);
}

/// @nodoc
mixin _$OtpResponseDto {
  int get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  dynamic get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OtpResponseDtoCopyWith<OtpResponseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OtpResponseDtoCopyWith<$Res> {
  factory $OtpResponseDtoCopyWith(
          OtpResponseDto value, $Res Function(OtpResponseDto) then) =
      _$OtpResponseDtoCopyWithImpl<$Res, OtpResponseDto>;
  @useResult
  $Res call({int status, String message, dynamic data});
}

/// @nodoc
class _$OtpResponseDtoCopyWithImpl<$Res, $Val extends OtpResponseDto>
    implements $OtpResponseDtoCopyWith<$Res> {
  _$OtpResponseDtoCopyWithImpl(this._value, this._then);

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
abstract class _$$_OtpResponseDtoCopyWith<$Res>
    implements $OtpResponseDtoCopyWith<$Res> {
  factory _$$_OtpResponseDtoCopyWith(
          _$_OtpResponseDto value, $Res Function(_$_OtpResponseDto) then) =
      __$$_OtpResponseDtoCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int status, String message, dynamic data});
}

/// @nodoc
class __$$_OtpResponseDtoCopyWithImpl<$Res>
    extends _$OtpResponseDtoCopyWithImpl<$Res, _$_OtpResponseDto>
    implements _$$_OtpResponseDtoCopyWith<$Res> {
  __$$_OtpResponseDtoCopyWithImpl(
      _$_OtpResponseDto _value, $Res Function(_$_OtpResponseDto) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? data = freezed,
  }) {
    return _then(_$_OtpResponseDto(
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
class _$_OtpResponseDto implements _OtpResponseDto {
  const _$_OtpResponseDto(
      {required this.status, required this.message, this.data = null});

  factory _$_OtpResponseDto.fromJson(Map<String, dynamic> json) =>
      _$$_OtpResponseDtoFromJson(json);

  @override
  final int status;
  @override
  final String message;
  @override
  @JsonKey()
  final dynamic data;

  @override
  String toString() {
    return 'OtpResponseDto(status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_OtpResponseDto &&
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
  _$$_OtpResponseDtoCopyWith<_$_OtpResponseDto> get copyWith =>
      __$$_OtpResponseDtoCopyWithImpl<_$_OtpResponseDto>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_OtpResponseDtoToJson(
      this,
    );
  }
}

abstract class _OtpResponseDto implements OtpResponseDto {
  const factory _OtpResponseDto(
      {required final int status,
      required final String message,
      final dynamic data}) = _$_OtpResponseDto;

  factory _OtpResponseDto.fromJson(Map<String, dynamic> json) =
      _$_OtpResponseDto.fromJson;

  @override
  int get status;
  @override
  String get message;
  @override
  dynamic get data;
  @override
  @JsonKey(ignore: true)
  _$$_OtpResponseDtoCopyWith<_$_OtpResponseDto> get copyWith =>
      throw _privateConstructorUsedError;
}
