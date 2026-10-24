// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'call_history_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CallHistoryEntity {

 String get callId; String get channelId; CallStatus get callStatus; CallUserEntity get caller; CallUserEntity get receiver; DateTime? get createdAt; DateTime? get updatedAt; DateTime? get startTime; DateTime? get endTime; CallType get callType; bool get hasRead;
/// Create a copy of CallHistoryEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallHistoryEntityCopyWith<CallHistoryEntity> get copyWith => _$CallHistoryEntityCopyWithImpl<CallHistoryEntity>(this as CallHistoryEntity, _$identity);

  /// Serializes this CallHistoryEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CallHistoryEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallHistoryEntity&&(identical(other.callId, _this.callId) || other.callId == _this.callId)&&(identical(other.channelId, _this.channelId) || other.channelId == _this.channelId)&&(identical(other.callStatus, _this.callStatus) || other.callStatus == _this.callStatus)&&(identical(other.caller, _this.caller) || other.caller == _this.caller)&&(identical(other.receiver, _this.receiver) || other.receiver == _this.receiver)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.startTime, _this.startTime) || other.startTime == _this.startTime)&&(identical(other.endTime, _this.endTime) || other.endTime == _this.endTime)&&(identical(other.callType, _this.callType) || other.callType == _this.callType)&&(identical(other.hasRead, _this.hasRead) || other.hasRead == _this.hasRead));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CallHistoryEntity;
  return Object.hash(runtimeType,_this.callId,_this.channelId,_this.callStatus,_this.caller,_this.receiver,_this.createdAt,_this.updatedAt,_this.startTime,_this.endTime,_this.callType,_this.hasRead);
}

@override
String toString() {
  final _this = this as CallHistoryEntity;
  return 'CallHistoryEntity(callId: ${_this.callId}, channelId: ${_this.channelId}, callStatus: ${_this.callStatus}, caller: ${_this.caller}, receiver: ${_this.receiver}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, startTime: ${_this.startTime}, endTime: ${_this.endTime}, callType: ${_this.callType}, hasRead: ${_this.hasRead})';
}


}

/// @nodoc
abstract mixin class $CallHistoryEntityCopyWith<$Res>  {
  factory $CallHistoryEntityCopyWith(CallHistoryEntity value, $Res Function(CallHistoryEntity) _then) = _$CallHistoryEntityCopyWithImpl;
@useResult
$Res call({
 String callId, String channelId, CallStatus callStatus, CallUserEntity caller, CallUserEntity receiver, DateTime? createdAt, DateTime? updatedAt, DateTime? startTime, DateTime? endTime, CallType callType, bool hasRead
});


$CallUserEntityCopyWith<$Res> get caller;$CallUserEntityCopyWith<$Res> get receiver;

}
/// @nodoc
class _$CallHistoryEntityCopyWithImpl<$Res>
    implements $CallHistoryEntityCopyWith<$Res> {
  _$CallHistoryEntityCopyWithImpl(this._self, this._then);

  final CallHistoryEntity _self;
  final $Res Function(CallHistoryEntity) _then;

/// Create a copy of CallHistoryEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? callId = null,Object? channelId = null,Object? callStatus = null,Object? caller = null,Object? receiver = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? startTime = freezed,Object? endTime = freezed,Object? callType = null,Object? hasRead = null,}) {
  return _then(CallHistoryEntity(
callId: null == callId ? _self.callId : callId // ignore: cast_nullable_to_non_nullable
as String,channelId: null == channelId ? _self.channelId : channelId // ignore: cast_nullable_to_non_nullable
as String,callStatus: null == callStatus ? _self.callStatus : callStatus // ignore: cast_nullable_to_non_nullable
as CallStatus,caller: null == caller ? _self.caller : caller // ignore: cast_nullable_to_non_nullable
as CallUserEntity,receiver: null == receiver ? _self.receiver : receiver // ignore: cast_nullable_to_non_nullable
as CallUserEntity,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime?,callType: null == callType ? _self.callType : callType // ignore: cast_nullable_to_non_nullable
as CallType,hasRead: null == hasRead ? _self.hasRead : hasRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of CallHistoryEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CallUserEntityCopyWith<$Res> get caller {
  
  return $CallUserEntityCopyWith<$Res>(_self.caller, (value) {
    return _then(_self.copyWith(caller: value));
  });
}/// Create a copy of CallHistoryEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CallUserEntityCopyWith<$Res> get receiver {
  
  return $CallUserEntityCopyWith<$Res>(_self.receiver, (value) {
    return _then(_self.copyWith(receiver: value));
  });
}
}


/// Adds pattern-matching-related methods to [CallHistoryEntity].
extension CallHistoryEntityPatterns on CallHistoryEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CallHistoryEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CallHistoryEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CallHistoryEntity value)  $default,){
final _that = this;
switch (_that) {
case _CallHistoryEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CallHistoryEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CallHistoryEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String callId,  String channelId,  CallStatus callStatus,  CallUserEntity caller,  CallUserEntity receiver,  DateTime? createdAt,  DateTime? updatedAt,  DateTime? startTime,  DateTime? endTime,  CallType callType,  bool hasRead)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CallHistoryEntity() when $default != null:
return $default(_that.callId,_that.channelId,_that.callStatus,_that.caller,_that.receiver,_that.createdAt,_that.updatedAt,_that.startTime,_that.endTime,_that.callType,_that.hasRead);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String callId,  String channelId,  CallStatus callStatus,  CallUserEntity caller,  CallUserEntity receiver,  DateTime? createdAt,  DateTime? updatedAt,  DateTime? startTime,  DateTime? endTime,  CallType callType,  bool hasRead)  $default,) {final _that = this;
switch (_that) {
case _CallHistoryEntity():
return $default(_that.callId,_that.channelId,_that.callStatus,_that.caller,_that.receiver,_that.createdAt,_that.updatedAt,_that.startTime,_that.endTime,_that.callType,_that.hasRead);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String callId,  String channelId,  CallStatus callStatus,  CallUserEntity caller,  CallUserEntity receiver,  DateTime? createdAt,  DateTime? updatedAt,  DateTime? startTime,  DateTime? endTime,  CallType callType,  bool hasRead)?  $default,) {final _that = this;
switch (_that) {
case _CallHistoryEntity() when $default != null:
return $default(_that.callId,_that.channelId,_that.callStatus,_that.caller,_that.receiver,_that.createdAt,_that.updatedAt,_that.startTime,_that.endTime,_that.callType,_that.hasRead);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CallHistoryEntity implements CallHistoryEntity {
  const _CallHistoryEntity({required this.callId, required this.channelId, required this.callStatus, required this.caller, required this.receiver, this.createdAt, this.updatedAt, this.startTime, this.endTime, required this.callType, required this.hasRead});
  factory _CallHistoryEntity.fromJson(Map<String, dynamic> json) => _$CallHistoryEntityFromJson(json);

@override final  String callId;
@override final  String channelId;
@override final  CallStatus callStatus;
@override final  CallUserEntity caller;
@override final  CallUserEntity receiver;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;
@override final  DateTime? startTime;
@override final  DateTime? endTime;
@override final  CallType callType;
@override final  bool hasRead;

/// Create a copy of CallHistoryEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CallHistoryEntityCopyWith<_CallHistoryEntity> get copyWith => __$CallHistoryEntityCopyWithImpl<_CallHistoryEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CallHistoryEntityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallHistoryEntity&&(identical(other.callId, callId) || other.callId == callId)&&(identical(other.channelId, channelId) || other.channelId == channelId)&&(identical(other.callStatus, callStatus) || other.callStatus == callStatus)&&(identical(other.caller, caller) || other.caller == caller)&&(identical(other.receiver, receiver) || other.receiver == receiver)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.callType, callType) || other.callType == callType)&&(identical(other.hasRead, hasRead) || other.hasRead == hasRead));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,callId,channelId,callStatus,caller,receiver,createdAt,updatedAt,startTime,endTime,callType,hasRead);
}

@override
String toString() {
    return 'CallHistoryEntity(callId: $callId, channelId: $channelId, callStatus: $callStatus, caller: $caller, receiver: $receiver, createdAt: $createdAt, updatedAt: $updatedAt, startTime: $startTime, endTime: $endTime, callType: $callType, hasRead: $hasRead)';
}


}

/// @nodoc
abstract mixin class _$CallHistoryEntityCopyWith<$Res> implements $CallHistoryEntityCopyWith<$Res> {
  factory _$CallHistoryEntityCopyWith(_CallHistoryEntity value, $Res Function(_CallHistoryEntity) _then) = __$CallHistoryEntityCopyWithImpl;
@override @useResult
$Res call({
 String callId, String channelId, CallStatus callStatus, CallUserEntity caller, CallUserEntity receiver, DateTime? createdAt, DateTime? updatedAt, DateTime? startTime, DateTime? endTime, CallType callType, bool hasRead
});


@override $CallUserEntityCopyWith<$Res> get caller;@override $CallUserEntityCopyWith<$Res> get receiver;

}
/// @nodoc
class __$CallHistoryEntityCopyWithImpl<$Res>
    implements _$CallHistoryEntityCopyWith<$Res> {
  __$CallHistoryEntityCopyWithImpl(this._self, this._then);

  final _CallHistoryEntity _self;
  final $Res Function(_CallHistoryEntity) _then;

/// Create a copy of CallHistoryEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? callId = null,Object? channelId = null,Object? callStatus = null,Object? caller = null,Object? receiver = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? startTime = freezed,Object? endTime = freezed,Object? callType = null,Object? hasRead = null,}) {
  return _then(_CallHistoryEntity(
callId: null == callId ? _self.callId : callId // ignore: cast_nullable_to_non_nullable
as String,channelId: null == channelId ? _self.channelId : channelId // ignore: cast_nullable_to_non_nullable
as String,callStatus: null == callStatus ? _self.callStatus : callStatus // ignore: cast_nullable_to_non_nullable
as CallStatus,caller: null == caller ? _self.caller : caller // ignore: cast_nullable_to_non_nullable
as CallUserEntity,receiver: null == receiver ? _self.receiver : receiver // ignore: cast_nullable_to_non_nullable
as CallUserEntity,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime?,callType: null == callType ? _self.callType : callType // ignore: cast_nullable_to_non_nullable
as CallType,hasRead: null == hasRead ? _self.hasRead : hasRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of CallHistoryEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CallUserEntityCopyWith<$Res> get caller {
  
  return $CallUserEntityCopyWith<$Res>(_self.caller, (value) {
    return _then(_self.copyWith(caller: value));
  });
}/// Create a copy of CallHistoryEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CallUserEntityCopyWith<$Res> get receiver {
  
  return $CallUserEntityCopyWith<$Res>(_self.receiver, (value) {
    return _then(_self.copyWith(receiver: value));
  });
}
}

// dart format on
