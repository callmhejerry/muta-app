// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'call_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CallResponseDto {

 String? get token;@JsonKey(name: '_id') String get callId; String get channelId; dynamic get agoraUid; dynamic get caller; dynamic get receiver; String get callType; String get callStatus; String? get jwtToken;
/// Create a copy of CallResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallResponseDtoCopyWith<CallResponseDto> get copyWith => _$CallResponseDtoCopyWithImpl<CallResponseDto>(this as CallResponseDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CallResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallResponseDto&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.callId, _this.callId) || other.callId == _this.callId)&&(identical(other.channelId, _this.channelId) || other.channelId == _this.channelId)&&const DeepCollectionEquality().equals(other.agoraUid, _this.agoraUid)&&const DeepCollectionEquality().equals(other.caller, _this.caller)&&const DeepCollectionEquality().equals(other.receiver, _this.receiver)&&(identical(other.callType, _this.callType) || other.callType == _this.callType)&&(identical(other.callStatus, _this.callStatus) || other.callStatus == _this.callStatus)&&(identical(other.jwtToken, _this.jwtToken) || other.jwtToken == _this.jwtToken));
}


@override
int get hashCode {
  final _this = this as CallResponseDto;
  return Object.hash(runtimeType,_this.token,_this.callId,_this.channelId,const DeepCollectionEquality().hash(_this.agoraUid),const DeepCollectionEquality().hash(_this.caller),const DeepCollectionEquality().hash(_this.receiver),_this.callType,_this.callStatus,_this.jwtToken);
}

@override
String toString() {
  final _this = this as CallResponseDto;
  return 'CallResponseDto(token: ${_this.token}, callId: ${_this.callId}, channelId: ${_this.channelId}, agoraUid: ${_this.agoraUid}, caller: ${_this.caller}, receiver: ${_this.receiver}, callType: ${_this.callType}, callStatus: ${_this.callStatus}, jwtToken: ${_this.jwtToken})';
}


}

/// @nodoc
abstract mixin class $CallResponseDtoCopyWith<$Res>  {
  factory $CallResponseDtoCopyWith(CallResponseDto value, $Res Function(CallResponseDto) _then) = _$CallResponseDtoCopyWithImpl;
@useResult
$Res call({
 String? token,@JsonKey(name: '_id') String callId, String channelId, dynamic agoraUid, dynamic caller, dynamic receiver, String callType, String callStatus, String? jwtToken
});




}
/// @nodoc
class _$CallResponseDtoCopyWithImpl<$Res>
    implements $CallResponseDtoCopyWith<$Res> {
  _$CallResponseDtoCopyWithImpl(this._self, this._then);

  final CallResponseDto _self;
  final $Res Function(CallResponseDto) _then;

/// Create a copy of CallResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = freezed,Object? callId = null,Object? channelId = null,Object? agoraUid = freezed,Object? caller = freezed,Object? receiver = freezed,Object? callType = null,Object? callStatus = null,Object? jwtToken = freezed,}) {
  return _then(CallResponseDto(
token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,callId: null == callId ? _self.callId : callId // ignore: cast_nullable_to_non_nullable
as String,channelId: null == channelId ? _self.channelId : channelId // ignore: cast_nullable_to_non_nullable
as String,agoraUid: freezed == agoraUid ? _self.agoraUid : agoraUid // ignore: cast_nullable_to_non_nullable
as dynamic,caller: freezed == caller ? _self.caller : caller // ignore: cast_nullable_to_non_nullable
as dynamic,receiver: freezed == receiver ? _self.receiver : receiver // ignore: cast_nullable_to_non_nullable
as dynamic,callType: null == callType ? _self.callType : callType // ignore: cast_nullable_to_non_nullable
as String,callStatus: null == callStatus ? _self.callStatus : callStatus // ignore: cast_nullable_to_non_nullable
as String,jwtToken: freezed == jwtToken ? _self.jwtToken : jwtToken // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CallResponseDto].
extension CallResponseDtoPatterns on CallResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CallResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CallResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CallResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _CallResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CallResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _CallResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? token, @JsonKey(name: '_id')  String callId,  String channelId,  dynamic agoraUid,  dynamic caller,  dynamic receiver,  String callType,  String callStatus,  String? jwtToken)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CallResponseDto() when $default != null:
return $default(_that.token,_that.callId,_that.channelId,_that.agoraUid,_that.caller,_that.receiver,_that.callType,_that.callStatus,_that.jwtToken);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? token, @JsonKey(name: '_id')  String callId,  String channelId,  dynamic agoraUid,  dynamic caller,  dynamic receiver,  String callType,  String callStatus,  String? jwtToken)  $default,) {final _that = this;
switch (_that) {
case _CallResponseDto():
return $default(_that.token,_that.callId,_that.channelId,_that.agoraUid,_that.caller,_that.receiver,_that.callType,_that.callStatus,_that.jwtToken);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? token, @JsonKey(name: '_id')  String callId,  String channelId,  dynamic agoraUid,  dynamic caller,  dynamic receiver,  String callType,  String callStatus,  String? jwtToken)?  $default,) {final _that = this;
switch (_that) {
case _CallResponseDto() when $default != null:
return $default(_that.token,_that.callId,_that.channelId,_that.agoraUid,_that.caller,_that.receiver,_that.callType,_that.callStatus,_that.jwtToken);case _:
  return null;

}
}

}

/// @nodoc


class _CallResponseDto extends CallResponseDto {
  const _CallResponseDto({this.token, @JsonKey(name: '_id') required this.callId, required this.channelId, this.agoraUid, required this.caller, required this.receiver, required this.callType, required this.callStatus, this.jwtToken}): super._();
  

@override final  String? token;
@override@JsonKey(name: '_id') final  String callId;
@override final  String channelId;
@override final  dynamic agoraUid;
@override final  dynamic caller;
@override final  dynamic receiver;
@override final  String callType;
@override final  String callStatus;
@override final  String? jwtToken;

/// Create a copy of CallResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CallResponseDtoCopyWith<_CallResponseDto> get copyWith => __$CallResponseDtoCopyWithImpl<_CallResponseDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallResponseDto&&(identical(other.token, token) || other.token == token)&&(identical(other.callId, callId) || other.callId == callId)&&(identical(other.channelId, channelId) || other.channelId == channelId)&&const DeepCollectionEquality().equals(other.agoraUid, agoraUid)&&const DeepCollectionEquality().equals(other.caller, caller)&&const DeepCollectionEquality().equals(other.receiver, receiver)&&(identical(other.callType, callType) || other.callType == callType)&&(identical(other.callStatus, callStatus) || other.callStatus == callStatus)&&(identical(other.jwtToken, jwtToken) || other.jwtToken == jwtToken));
}


@override
int get hashCode {
    return Object.hash(runtimeType,token,callId,channelId,const DeepCollectionEquality().hash(agoraUid),const DeepCollectionEquality().hash(caller),const DeepCollectionEquality().hash(receiver),callType,callStatus,jwtToken);
}

@override
String toString() {
    return 'CallResponseDto(token: $token, callId: $callId, channelId: $channelId, agoraUid: $agoraUid, caller: $caller, receiver: $receiver, callType: $callType, callStatus: $callStatus, jwtToken: $jwtToken)';
}


}

/// @nodoc
abstract mixin class _$CallResponseDtoCopyWith<$Res> implements $CallResponseDtoCopyWith<$Res> {
  factory _$CallResponseDtoCopyWith(_CallResponseDto value, $Res Function(_CallResponseDto) _then) = __$CallResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String? token,@JsonKey(name: '_id') String callId, String channelId, dynamic agoraUid, dynamic caller, dynamic receiver, String callType, String callStatus, String? jwtToken
});




}
/// @nodoc
class __$CallResponseDtoCopyWithImpl<$Res>
    implements _$CallResponseDtoCopyWith<$Res> {
  __$CallResponseDtoCopyWithImpl(this._self, this._then);

  final _CallResponseDto _self;
  final $Res Function(_CallResponseDto) _then;

/// Create a copy of CallResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = freezed,Object? callId = null,Object? channelId = null,Object? agoraUid = freezed,Object? caller = freezed,Object? receiver = freezed,Object? callType = null,Object? callStatus = null,Object? jwtToken = freezed,}) {
  return _then(_CallResponseDto(
token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,callId: null == callId ? _self.callId : callId // ignore: cast_nullable_to_non_nullable
as String,channelId: null == channelId ? _self.channelId : channelId // ignore: cast_nullable_to_non_nullable
as String,agoraUid: freezed == agoraUid ? _self.agoraUid : agoraUid // ignore: cast_nullable_to_non_nullable
as dynamic,caller: freezed == caller ? _self.caller : caller // ignore: cast_nullable_to_non_nullable
as dynamic,receiver: freezed == receiver ? _self.receiver : receiver // ignore: cast_nullable_to_non_nullable
as dynamic,callType: null == callType ? _self.callType : callType // ignore: cast_nullable_to_non_nullable
as String,callStatus: null == callStatus ? _self.callStatus : callStatus // ignore: cast_nullable_to_non_nullable
as String,jwtToken: freezed == jwtToken ? _self.jwtToken : jwtToken // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$CallParticipantDto {

 String get userId;@JsonKey(name: 'firstName') String get name; dynamic get image;
/// Create a copy of CallParticipantDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallParticipantDtoCopyWith<CallParticipantDto> get copyWith => _$CallParticipantDtoCopyWithImpl<CallParticipantDto>(this as CallParticipantDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CallParticipantDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallParticipantDto&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.image, _this.image));
}


@override
int get hashCode {
  final _this = this as CallParticipantDto;
  return Object.hash(runtimeType,_this.userId,_this.name,const DeepCollectionEquality().hash(_this.image));
}

@override
String toString() {
  final _this = this as CallParticipantDto;
  return 'CallParticipantDto(userId: ${_this.userId}, name: ${_this.name}, image: ${_this.image})';
}


}

/// @nodoc
abstract mixin class $CallParticipantDtoCopyWith<$Res>  {
  factory $CallParticipantDtoCopyWith(CallParticipantDto value, $Res Function(CallParticipantDto) _then) = _$CallParticipantDtoCopyWithImpl;
@useResult
$Res call({
 String userId,@JsonKey(name: 'firstName') String name, dynamic image
});




}
/// @nodoc
class _$CallParticipantDtoCopyWithImpl<$Res>
    implements $CallParticipantDtoCopyWith<$Res> {
  _$CallParticipantDtoCopyWithImpl(this._self, this._then);

  final CallParticipantDto _self;
  final $Res Function(CallParticipantDto) _then;

/// Create a copy of CallParticipantDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? name = null,Object? image = freezed,}) {
  return _then(CallParticipantDto(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}

}


/// Adds pattern-matching-related methods to [CallParticipantDto].
extension CallParticipantDtoPatterns on CallParticipantDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CallParticipantDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CallParticipantDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CallParticipantDto value)  $default,){
final _that = this;
switch (_that) {
case _CallParticipantDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CallParticipantDto value)?  $default,){
final _that = this;
switch (_that) {
case _CallParticipantDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId, @JsonKey(name: 'firstName')  String name,  dynamic image)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CallParticipantDto() when $default != null:
return $default(_that.userId,_that.name,_that.image);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId, @JsonKey(name: 'firstName')  String name,  dynamic image)  $default,) {final _that = this;
switch (_that) {
case _CallParticipantDto():
return $default(_that.userId,_that.name,_that.image);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId, @JsonKey(name: 'firstName')  String name,  dynamic image)?  $default,) {final _that = this;
switch (_that) {
case _CallParticipantDto() when $default != null:
return $default(_that.userId,_that.name,_that.image);case _:
  return null;

}
}

}

/// @nodoc


class _CallParticipantDto extends CallParticipantDto {
  const _CallParticipantDto({required this.userId, @JsonKey(name: 'firstName') required this.name, this.image}): super._();
  

@override final  String userId;
@override@JsonKey(name: 'firstName') final  String name;
@override final  dynamic image;

/// Create a copy of CallParticipantDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CallParticipantDtoCopyWith<_CallParticipantDto> get copyWith => __$CallParticipantDtoCopyWithImpl<_CallParticipantDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallParticipantDto&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.image, image));
}


@override
int get hashCode {
    return Object.hash(runtimeType,userId,name,const DeepCollectionEquality().hash(image));
}

@override
String toString() {
    return 'CallParticipantDto(userId: $userId, name: $name, image: $image)';
}


}

/// @nodoc
abstract mixin class _$CallParticipantDtoCopyWith<$Res> implements $CallParticipantDtoCopyWith<$Res> {
  factory _$CallParticipantDtoCopyWith(_CallParticipantDto value, $Res Function(_CallParticipantDto) _then) = __$CallParticipantDtoCopyWithImpl;
@override @useResult
$Res call({
 String userId,@JsonKey(name: 'firstName') String name, dynamic image
});




}
/// @nodoc
class __$CallParticipantDtoCopyWithImpl<$Res>
    implements _$CallParticipantDtoCopyWith<$Res> {
  __$CallParticipantDtoCopyWithImpl(this._self, this._then);

  final _CallParticipantDto _self;
  final $Res Function(_CallParticipantDto) _then;

/// Create a copy of CallParticipantDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? name = null,Object? image = freezed,}) {
  return _then(_CallParticipantDto(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}

// dart format on
