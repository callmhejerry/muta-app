// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'agora_token_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AgoraTokenResponseDto {

 String get token; String get channelName; int get agoraUid;
/// Create a copy of AgoraTokenResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AgoraTokenResponseDtoCopyWith<AgoraTokenResponseDto> get copyWith => _$AgoraTokenResponseDtoCopyWithImpl<AgoraTokenResponseDto>(this as AgoraTokenResponseDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AgoraTokenResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AgoraTokenResponseDto&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.channelName, _this.channelName) || other.channelName == _this.channelName)&&(identical(other.agoraUid, _this.agoraUid) || other.agoraUid == _this.agoraUid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AgoraTokenResponseDto;
  return Object.hash(runtimeType,_this.token,_this.channelName,_this.agoraUid);
}

@override
String toString() {
  final _this = this as AgoraTokenResponseDto;
  return 'AgoraTokenResponseDto(token: ${_this.token}, channelName: ${_this.channelName}, agoraUid: ${_this.agoraUid})';
}


}

/// @nodoc
abstract mixin class $AgoraTokenResponseDtoCopyWith<$Res>  {
  factory $AgoraTokenResponseDtoCopyWith(AgoraTokenResponseDto value, $Res Function(AgoraTokenResponseDto) _then) = _$AgoraTokenResponseDtoCopyWithImpl;
@useResult
$Res call({
 String token, String channelName, int agoraUid
});




}
/// @nodoc
class _$AgoraTokenResponseDtoCopyWithImpl<$Res>
    implements $AgoraTokenResponseDtoCopyWith<$Res> {
  _$AgoraTokenResponseDtoCopyWithImpl(this._self, this._then);

  final AgoraTokenResponseDto _self;
  final $Res Function(AgoraTokenResponseDto) _then;

/// Create a copy of AgoraTokenResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = null,Object? channelName = null,Object? agoraUid = null,}) {
  return _then(AgoraTokenResponseDto(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,channelName: null == channelName ? _self.channelName : channelName // ignore: cast_nullable_to_non_nullable
as String,agoraUid: null == agoraUid ? _self.agoraUid : agoraUid // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AgoraTokenResponseDto].
extension AgoraTokenResponseDtoPatterns on AgoraTokenResponseDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AgoraTokenResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AgoraTokenResponseDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AgoraTokenResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AgoraTokenResponseDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AgoraTokenResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AgoraTokenResponseDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String token,  String channelName,  int agoraUid)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AgoraTokenResponseDto() when $default != null:
return $default(_that.token,_that.channelName,_that.agoraUid);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String token,  String channelName,  int agoraUid)  $default,) {final _that = this;
switch (_that) {
case _AgoraTokenResponseDto():
return $default(_that.token,_that.channelName,_that.agoraUid);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String token,  String channelName,  int agoraUid)?  $default,) {final _that = this;
switch (_that) {
case _AgoraTokenResponseDto() when $default != null:
return $default(_that.token,_that.channelName,_that.agoraUid);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _AgoraTokenResponseDto implements AgoraTokenResponseDto {
  const _AgoraTokenResponseDto({required this.token, required this.channelName, required this.agoraUid});
  factory _AgoraTokenResponseDto.fromJson(Map<String, dynamic> json) => _$AgoraTokenResponseDtoFromJson(json);

@override final  String token;
@override final  String channelName;
@override final  int agoraUid;

/// Create a copy of AgoraTokenResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AgoraTokenResponseDtoCopyWith<_AgoraTokenResponseDto> get copyWith => __$AgoraTokenResponseDtoCopyWithImpl<_AgoraTokenResponseDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AgoraTokenResponseDto&&(identical(other.token, token) || other.token == token)&&(identical(other.channelName, channelName) || other.channelName == channelName)&&(identical(other.agoraUid, agoraUid) || other.agoraUid == agoraUid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,token,channelName,agoraUid);
}

@override
String toString() {
    return 'AgoraTokenResponseDto(token: $token, channelName: $channelName, agoraUid: $agoraUid)';
}


}

/// @nodoc
abstract mixin class _$AgoraTokenResponseDtoCopyWith<$Res> implements $AgoraTokenResponseDtoCopyWith<$Res> {
  factory _$AgoraTokenResponseDtoCopyWith(_AgoraTokenResponseDto value, $Res Function(_AgoraTokenResponseDto) _then) = __$AgoraTokenResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String token, String channelName, int agoraUid
});




}
/// @nodoc
class __$AgoraTokenResponseDtoCopyWithImpl<$Res>
    implements _$AgoraTokenResponseDtoCopyWith<$Res> {
  __$AgoraTokenResponseDtoCopyWithImpl(this._self, this._then);

  final _AgoraTokenResponseDto _self;
  final $Res Function(_AgoraTokenResponseDto) _then;

/// Create a copy of AgoraTokenResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = null,Object? channelName = null,Object? agoraUid = null,}) {
  return _then(_AgoraTokenResponseDto(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,channelName: null == channelName ? _self.channelName : channelName // ignore: cast_nullable_to_non_nullable
as String,agoraUid: null == agoraUid ? _self.agoraUid : agoraUid // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
