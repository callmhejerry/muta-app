// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'call_history_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CallHistoryDto {

@JsonKey(name: '_id', defaultValue: '') String get id;@JsonKey(name: 'callId', defaultValue: '') String get callId;@JsonKey(name: 'channelId', defaultValue: '') String get channelId;@JsonKey(name: "status") String get callStatus;@JsonKey(name: "callerId") CallUserDto get caller;@JsonKey(name: "receiverId") CallUserDto get receiver; String? get createdAt; String? get updatedAt; String? get startTime; String? get endTime; String get callType; bool get isRead;
/// Create a copy of CallHistoryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallHistoryDtoCopyWith<CallHistoryDto> get copyWith => _$CallHistoryDtoCopyWithImpl<CallHistoryDto>(this as CallHistoryDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CallHistoryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallHistoryDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.callId, _this.callId) || other.callId == _this.callId)&&(identical(other.channelId, _this.channelId) || other.channelId == _this.channelId)&&(identical(other.callStatus, _this.callStatus) || other.callStatus == _this.callStatus)&&(identical(other.caller, _this.caller) || other.caller == _this.caller)&&(identical(other.receiver, _this.receiver) || other.receiver == _this.receiver)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.startTime, _this.startTime) || other.startTime == _this.startTime)&&(identical(other.endTime, _this.endTime) || other.endTime == _this.endTime)&&(identical(other.callType, _this.callType) || other.callType == _this.callType)&&(identical(other.isRead, _this.isRead) || other.isRead == _this.isRead));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CallHistoryDto;
  return Object.hash(runtimeType,_this.id,_this.callId,_this.channelId,_this.callStatus,_this.caller,_this.receiver,_this.createdAt,_this.updatedAt,_this.startTime,_this.endTime,_this.callType,_this.isRead);
}

@override
String toString() {
  final _this = this as CallHistoryDto;
  return 'CallHistoryDto(id: ${_this.id}, callId: ${_this.callId}, channelId: ${_this.channelId}, callStatus: ${_this.callStatus}, caller: ${_this.caller}, receiver: ${_this.receiver}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, startTime: ${_this.startTime}, endTime: ${_this.endTime}, callType: ${_this.callType}, isRead: ${_this.isRead})';
}


}

/// @nodoc
abstract mixin class $CallHistoryDtoCopyWith<$Res>  {
  factory $CallHistoryDtoCopyWith(CallHistoryDto value, $Res Function(CallHistoryDto) _then) = _$CallHistoryDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '_id', defaultValue: '') String id,@JsonKey(name: 'callId', defaultValue: '') String callId,@JsonKey(name: 'channelId', defaultValue: '') String channelId,@JsonKey(name: "status") String callStatus,@JsonKey(name: "callerId") CallUserDto caller,@JsonKey(name: "receiverId") CallUserDto receiver, String? createdAt, String? updatedAt, String? startTime, String? endTime, String callType, bool isRead
});


$CallUserDtoCopyWith<$Res> get caller;$CallUserDtoCopyWith<$Res> get receiver;

}
/// @nodoc
class _$CallHistoryDtoCopyWithImpl<$Res>
    implements $CallHistoryDtoCopyWith<$Res> {
  _$CallHistoryDtoCopyWithImpl(this._self, this._then);

  final CallHistoryDto _self;
  final $Res Function(CallHistoryDto) _then;

/// Create a copy of CallHistoryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? callId = null,Object? channelId = null,Object? callStatus = null,Object? caller = null,Object? receiver = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? startTime = freezed,Object? endTime = freezed,Object? callType = null,Object? isRead = null,}) {
  return _then(CallHistoryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,callId: null == callId ? _self.callId : callId // ignore: cast_nullable_to_non_nullable
as String,channelId: null == channelId ? _self.channelId : channelId // ignore: cast_nullable_to_non_nullable
as String,callStatus: null == callStatus ? _self.callStatus : callStatus // ignore: cast_nullable_to_non_nullable
as String,caller: null == caller ? _self.caller : caller // ignore: cast_nullable_to_non_nullable
as CallUserDto,receiver: null == receiver ? _self.receiver : receiver // ignore: cast_nullable_to_non_nullable
as CallUserDto,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String?,callType: null == callType ? _self.callType : callType // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of CallHistoryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CallUserDtoCopyWith<$Res> get caller {
  
  return $CallUserDtoCopyWith<$Res>(_self.caller, (value) {
    return _then(_self.copyWith(caller: value));
  });
}/// Create a copy of CallHistoryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CallUserDtoCopyWith<$Res> get receiver {
  
  return $CallUserDtoCopyWith<$Res>(_self.receiver, (value) {
    return _then(_self.copyWith(receiver: value));
  });
}
}


/// Adds pattern-matching-related methods to [CallHistoryDto].
extension CallHistoryDtoPatterns on CallHistoryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CallHistoryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CallHistoryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CallHistoryDto value)  $default,){
final _that = this;
switch (_that) {
case _CallHistoryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CallHistoryDto value)?  $default,){
final _that = this;
switch (_that) {
case _CallHistoryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '_id', defaultValue: '')  String id, @JsonKey(name: 'callId', defaultValue: '')  String callId, @JsonKey(name: 'channelId', defaultValue: '')  String channelId, @JsonKey(name: "status")  String callStatus, @JsonKey(name: "callerId")  CallUserDto caller, @JsonKey(name: "receiverId")  CallUserDto receiver,  String? createdAt,  String? updatedAt,  String? startTime,  String? endTime,  String callType,  bool isRead)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CallHistoryDto() when $default != null:
return $default(_that.id,_that.callId,_that.channelId,_that.callStatus,_that.caller,_that.receiver,_that.createdAt,_that.updatedAt,_that.startTime,_that.endTime,_that.callType,_that.isRead);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '_id', defaultValue: '')  String id, @JsonKey(name: 'callId', defaultValue: '')  String callId, @JsonKey(name: 'channelId', defaultValue: '')  String channelId, @JsonKey(name: "status")  String callStatus, @JsonKey(name: "callerId")  CallUserDto caller, @JsonKey(name: "receiverId")  CallUserDto receiver,  String? createdAt,  String? updatedAt,  String? startTime,  String? endTime,  String callType,  bool isRead)  $default,) {final _that = this;
switch (_that) {
case _CallHistoryDto():
return $default(_that.id,_that.callId,_that.channelId,_that.callStatus,_that.caller,_that.receiver,_that.createdAt,_that.updatedAt,_that.startTime,_that.endTime,_that.callType,_that.isRead);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '_id', defaultValue: '')  String id, @JsonKey(name: 'callId', defaultValue: '')  String callId, @JsonKey(name: 'channelId', defaultValue: '')  String channelId, @JsonKey(name: "status")  String callStatus, @JsonKey(name: "callerId")  CallUserDto caller, @JsonKey(name: "receiverId")  CallUserDto receiver,  String? createdAt,  String? updatedAt,  String? startTime,  String? endTime,  String callType,  bool isRead)?  $default,) {final _that = this;
switch (_that) {
case _CallHistoryDto() when $default != null:
return $default(_that.id,_that.callId,_that.channelId,_that.callStatus,_that.caller,_that.receiver,_that.createdAt,_that.updatedAt,_that.startTime,_that.endTime,_that.callType,_that.isRead);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _CallHistoryDto extends CallHistoryDto {
  const _CallHistoryDto({@JsonKey(name: '_id', defaultValue: '') required this.id, @JsonKey(name: 'callId', defaultValue: '') required this.callId, @JsonKey(name: 'channelId', defaultValue: '') required this.channelId, @JsonKey(name: "status") required this.callStatus, @JsonKey(name: "callerId") required this.caller, @JsonKey(name: "receiverId") required this.receiver, this.createdAt, this.updatedAt, this.startTime, this.endTime, required this.callType, required this.isRead}): super._();
  factory _CallHistoryDto.fromJson(Map<String, dynamic> json) => _$CallHistoryDtoFromJson(json);

@override@JsonKey(name: '_id', defaultValue: '') final  String id;
@override@JsonKey(name: 'callId', defaultValue: '') final  String callId;
@override@JsonKey(name: 'channelId', defaultValue: '') final  String channelId;
@override@JsonKey(name: "status") final  String callStatus;
@override@JsonKey(name: "callerId") final  CallUserDto caller;
@override@JsonKey(name: "receiverId") final  CallUserDto receiver;
@override final  String? createdAt;
@override final  String? updatedAt;
@override final  String? startTime;
@override final  String? endTime;
@override final  String callType;
@override final  bool isRead;

/// Create a copy of CallHistoryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CallHistoryDtoCopyWith<_CallHistoryDto> get copyWith => __$CallHistoryDtoCopyWithImpl<_CallHistoryDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallHistoryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.callId, callId) || other.callId == callId)&&(identical(other.channelId, channelId) || other.channelId == channelId)&&(identical(other.callStatus, callStatus) || other.callStatus == callStatus)&&(identical(other.caller, caller) || other.caller == caller)&&(identical(other.receiver, receiver) || other.receiver == receiver)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.callType, callType) || other.callType == callType)&&(identical(other.isRead, isRead) || other.isRead == isRead));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,callId,channelId,callStatus,caller,receiver,createdAt,updatedAt,startTime,endTime,callType,isRead);
}

@override
String toString() {
    return 'CallHistoryDto(id: $id, callId: $callId, channelId: $channelId, callStatus: $callStatus, caller: $caller, receiver: $receiver, createdAt: $createdAt, updatedAt: $updatedAt, startTime: $startTime, endTime: $endTime, callType: $callType, isRead: $isRead)';
}


}

/// @nodoc
abstract mixin class _$CallHistoryDtoCopyWith<$Res> implements $CallHistoryDtoCopyWith<$Res> {
  factory _$CallHistoryDtoCopyWith(_CallHistoryDto value, $Res Function(_CallHistoryDto) _then) = __$CallHistoryDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '_id', defaultValue: '') String id,@JsonKey(name: 'callId', defaultValue: '') String callId,@JsonKey(name: 'channelId', defaultValue: '') String channelId,@JsonKey(name: "status") String callStatus,@JsonKey(name: "callerId") CallUserDto caller,@JsonKey(name: "receiverId") CallUserDto receiver, String? createdAt, String? updatedAt, String? startTime, String? endTime, String callType, bool isRead
});


@override $CallUserDtoCopyWith<$Res> get caller;@override $CallUserDtoCopyWith<$Res> get receiver;

}
/// @nodoc
class __$CallHistoryDtoCopyWithImpl<$Res>
    implements _$CallHistoryDtoCopyWith<$Res> {
  __$CallHistoryDtoCopyWithImpl(this._self, this._then);

  final _CallHistoryDto _self;
  final $Res Function(_CallHistoryDto) _then;

/// Create a copy of CallHistoryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? callId = null,Object? channelId = null,Object? callStatus = null,Object? caller = null,Object? receiver = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? startTime = freezed,Object? endTime = freezed,Object? callType = null,Object? isRead = null,}) {
  return _then(_CallHistoryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,callId: null == callId ? _self.callId : callId // ignore: cast_nullable_to_non_nullable
as String,channelId: null == channelId ? _self.channelId : channelId // ignore: cast_nullable_to_non_nullable
as String,callStatus: null == callStatus ? _self.callStatus : callStatus // ignore: cast_nullable_to_non_nullable
as String,caller: null == caller ? _self.caller : caller // ignore: cast_nullable_to_non_nullable
as CallUserDto,receiver: null == receiver ? _self.receiver : receiver // ignore: cast_nullable_to_non_nullable
as CallUserDto,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String?,callType: null == callType ? _self.callType : callType // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of CallHistoryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CallUserDtoCopyWith<$Res> get caller {
  
  return $CallUserDtoCopyWith<$Res>(_self.caller, (value) {
    return _then(_self.copyWith(caller: value));
  });
}/// Create a copy of CallHistoryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CallUserDtoCopyWith<$Res> get receiver {
  
  return $CallUserDtoCopyWith<$Res>(_self.receiver, (value) {
    return _then(_self.copyWith(receiver: value));
  });
}
}

/// @nodoc
mixin _$CallUserDto {

@JsonKey(name: '_id') String get id;@JsonKey(defaultValue: '') String get firstName;@JsonKey(defaultValue: '') String get lastName; String? get imageUrl;
/// Create a copy of CallUserDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallUserDtoCopyWith<CallUserDto> get copyWith => _$CallUserDtoCopyWithImpl<CallUserDto>(this as CallUserDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CallUserDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallUserDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl));
}


@override
int get hashCode {
  final _this = this as CallUserDto;
  return Object.hash(runtimeType,_this.id,_this.firstName,_this.lastName,_this.imageUrl);
}

@override
String toString() {
  final _this = this as CallUserDto;
  return 'CallUserDto(id: ${_this.id}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, imageUrl: ${_this.imageUrl})';
}


}

/// @nodoc
abstract mixin class $CallUserDtoCopyWith<$Res>  {
  factory $CallUserDtoCopyWith(CallUserDto value, $Res Function(CallUserDto) _then) = _$CallUserDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '_id') String id,@JsonKey(defaultValue: '') String firstName,@JsonKey(defaultValue: '') String lastName, String? imageUrl
});




}
/// @nodoc
class _$CallUserDtoCopyWithImpl<$Res>
    implements $CallUserDtoCopyWith<$Res> {
  _$CallUserDtoCopyWithImpl(this._self, this._then);

  final CallUserDto _self;
  final $Res Function(CallUserDto) _then;

/// Create a copy of CallUserDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? firstName = null,Object? lastName = null,Object? imageUrl = freezed,}) {
  return _then(CallUserDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CallUserDto].
extension CallUserDtoPatterns on CallUserDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CallUserDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CallUserDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CallUserDto value)  $default,){
final _that = this;
switch (_that) {
case _CallUserDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CallUserDto value)?  $default,){
final _that = this;
switch (_that) {
case _CallUserDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id, @JsonKey(defaultValue: '')  String firstName, @JsonKey(defaultValue: '')  String lastName,  String? imageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CallUserDto() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.imageUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id, @JsonKey(defaultValue: '')  String firstName, @JsonKey(defaultValue: '')  String lastName,  String? imageUrl)  $default,) {final _that = this;
switch (_that) {
case _CallUserDto():
return $default(_that.id,_that.firstName,_that.lastName,_that.imageUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '_id')  String id, @JsonKey(defaultValue: '')  String firstName, @JsonKey(defaultValue: '')  String lastName,  String? imageUrl)?  $default,) {final _that = this;
switch (_that) {
case _CallUserDto() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.imageUrl);case _:
  return null;

}
}

}

/// @nodoc


class _CallUserDto extends CallUserDto {
  const _CallUserDto({@JsonKey(name: '_id') required this.id, @JsonKey(defaultValue: '') required this.firstName, @JsonKey(defaultValue: '') required this.lastName, this.imageUrl}): super._();
  

@override@JsonKey(name: '_id') final  String id;
@override@JsonKey(defaultValue: '') final  String firstName;
@override@JsonKey(defaultValue: '') final  String lastName;
@override final  String? imageUrl;

/// Create a copy of CallUserDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CallUserDtoCopyWith<_CallUserDto> get copyWith => __$CallUserDtoCopyWithImpl<_CallUserDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallUserDto&&(identical(other.id, id) || other.id == id)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,firstName,lastName,imageUrl);
}

@override
String toString() {
    return 'CallUserDto(id: $id, firstName: $firstName, lastName: $lastName, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class _$CallUserDtoCopyWith<$Res> implements $CallUserDtoCopyWith<$Res> {
  factory _$CallUserDtoCopyWith(_CallUserDto value, $Res Function(_CallUserDto) _then) = __$CallUserDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '_id') String id,@JsonKey(defaultValue: '') String firstName,@JsonKey(defaultValue: '') String lastName, String? imageUrl
});




}
/// @nodoc
class __$CallUserDtoCopyWithImpl<$Res>
    implements _$CallUserDtoCopyWith<$Res> {
  __$CallUserDtoCopyWithImpl(this._self, this._then);

  final _CallUserDto _self;
  final $Res Function(_CallUserDto) _then;

/// Create a copy of CallUserDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? firstName = null,Object? lastName = null,Object? imageUrl = freezed,}) {
  return _then(_CallUserDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
