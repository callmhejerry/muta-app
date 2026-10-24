// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scheduled_call_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScheduledCallEntity {

 DateTime get callDate; String get startTime; String get endTime; String get description; CallEntity get callDetails;
/// Create a copy of ScheduledCallEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScheduledCallEntityCopyWith<ScheduledCallEntity> get copyWith => _$ScheduledCallEntityCopyWithImpl<ScheduledCallEntity>(this as ScheduledCallEntity, _$identity);

  /// Serializes this ScheduledCallEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ScheduledCallEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScheduledCallEntity&&(identical(other.callDate, _this.callDate) || other.callDate == _this.callDate)&&(identical(other.startTime, _this.startTime) || other.startTime == _this.startTime)&&(identical(other.endTime, _this.endTime) || other.endTime == _this.endTime)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.callDetails, _this.callDetails) || other.callDetails == _this.callDetails));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ScheduledCallEntity;
  return Object.hash(runtimeType,_this.callDate,_this.startTime,_this.endTime,_this.description,_this.callDetails);
}

@override
String toString() {
  final _this = this as ScheduledCallEntity;
  return 'ScheduledCallEntity(callDate: ${_this.callDate}, startTime: ${_this.startTime}, endTime: ${_this.endTime}, description: ${_this.description}, callDetails: ${_this.callDetails})';
}


}

/// @nodoc
abstract mixin class $ScheduledCallEntityCopyWith<$Res>  {
  factory $ScheduledCallEntityCopyWith(ScheduledCallEntity value, $Res Function(ScheduledCallEntity) _then) = _$ScheduledCallEntityCopyWithImpl;
@useResult
$Res call({
 DateTime callDate, String startTime, String endTime, String description, CallEntity callDetails
});


$CallEntityCopyWith<$Res> get callDetails;

}
/// @nodoc
class _$ScheduledCallEntityCopyWithImpl<$Res>
    implements $ScheduledCallEntityCopyWith<$Res> {
  _$ScheduledCallEntityCopyWithImpl(this._self, this._then);

  final ScheduledCallEntity _self;
  final $Res Function(ScheduledCallEntity) _then;

/// Create a copy of ScheduledCallEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? callDate = null,Object? startTime = null,Object? endTime = null,Object? description = null,Object? callDetails = null,}) {
  return _then(ScheduledCallEntity(
callDate: null == callDate ? _self.callDate : callDate // ignore: cast_nullable_to_non_nullable
as DateTime,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,callDetails: null == callDetails ? _self.callDetails : callDetails // ignore: cast_nullable_to_non_nullable
as CallEntity,
  ));
}
/// Create a copy of ScheduledCallEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CallEntityCopyWith<$Res> get callDetails {
  
  return $CallEntityCopyWith<$Res>(_self.callDetails, (value) {
    return _then(_self.copyWith(callDetails: value));
  });
}
}


/// Adds pattern-matching-related methods to [ScheduledCallEntity].
extension ScheduledCallEntityPatterns on ScheduledCallEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScheduledCallEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScheduledCallEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScheduledCallEntity value)  $default,){
final _that = this;
switch (_that) {
case _ScheduledCallEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScheduledCallEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ScheduledCallEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime callDate,  String startTime,  String endTime,  String description,  CallEntity callDetails)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScheduledCallEntity() when $default != null:
return $default(_that.callDate,_that.startTime,_that.endTime,_that.description,_that.callDetails);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime callDate,  String startTime,  String endTime,  String description,  CallEntity callDetails)  $default,) {final _that = this;
switch (_that) {
case _ScheduledCallEntity():
return $default(_that.callDate,_that.startTime,_that.endTime,_that.description,_that.callDetails);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime callDate,  String startTime,  String endTime,  String description,  CallEntity callDetails)?  $default,) {final _that = this;
switch (_that) {
case _ScheduledCallEntity() when $default != null:
return $default(_that.callDate,_that.startTime,_that.endTime,_that.description,_that.callDetails);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ScheduledCallEntity implements ScheduledCallEntity {
  const _ScheduledCallEntity({required this.callDate, required this.startTime, required this.endTime, required this.description, required this.callDetails});
  factory _ScheduledCallEntity.fromJson(Map<String, dynamic> json) => _$ScheduledCallEntityFromJson(json);

@override final  DateTime callDate;
@override final  String startTime;
@override final  String endTime;
@override final  String description;
@override final  CallEntity callDetails;

/// Create a copy of ScheduledCallEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScheduledCallEntityCopyWith<_ScheduledCallEntity> get copyWith => __$ScheduledCallEntityCopyWithImpl<_ScheduledCallEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScheduledCallEntityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScheduledCallEntity&&(identical(other.callDate, callDate) || other.callDate == callDate)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.description, description) || other.description == description)&&(identical(other.callDetails, callDetails) || other.callDetails == callDetails));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,callDate,startTime,endTime,description,callDetails);
}

@override
String toString() {
    return 'ScheduledCallEntity(callDate: $callDate, startTime: $startTime, endTime: $endTime, description: $description, callDetails: $callDetails)';
}


}

/// @nodoc
abstract mixin class _$ScheduledCallEntityCopyWith<$Res> implements $ScheduledCallEntityCopyWith<$Res> {
  factory _$ScheduledCallEntityCopyWith(_ScheduledCallEntity value, $Res Function(_ScheduledCallEntity) _then) = __$ScheduledCallEntityCopyWithImpl;
@override @useResult
$Res call({
 DateTime callDate, String startTime, String endTime, String description, CallEntity callDetails
});


@override $CallEntityCopyWith<$Res> get callDetails;

}
/// @nodoc
class __$ScheduledCallEntityCopyWithImpl<$Res>
    implements _$ScheduledCallEntityCopyWith<$Res> {
  __$ScheduledCallEntityCopyWithImpl(this._self, this._then);

  final _ScheduledCallEntity _self;
  final $Res Function(_ScheduledCallEntity) _then;

/// Create a copy of ScheduledCallEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? callDate = null,Object? startTime = null,Object? endTime = null,Object? description = null,Object? callDetails = null,}) {
  return _then(_ScheduledCallEntity(
callDate: null == callDate ? _self.callDate : callDate // ignore: cast_nullable_to_non_nullable
as DateTime,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,callDetails: null == callDetails ? _self.callDetails : callDetails // ignore: cast_nullable_to_non_nullable
as CallEntity,
  ));
}

/// Create a copy of ScheduledCallEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CallEntityCopyWith<$Res> get callDetails {
  
  return $CallEntityCopyWith<$Res>(_self.callDetails, (value) {
    return _then(_self.copyWith(callDetails: value));
  });
}
}

// dart format on
