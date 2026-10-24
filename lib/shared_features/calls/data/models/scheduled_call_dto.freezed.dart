// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scheduled_call_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScheduledCallDto {

 String get callDate; String get startTime; String get endTime; String? get description;@JsonKey(name: 'call') ScheduleCallResponseDto get callDetails;
/// Create a copy of ScheduledCallDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScheduledCallDtoCopyWith<ScheduledCallDto> get copyWith => _$ScheduledCallDtoCopyWithImpl<ScheduledCallDto>(this as ScheduledCallDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ScheduledCallDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScheduledCallDto&&(identical(other.callDate, _this.callDate) || other.callDate == _this.callDate)&&(identical(other.startTime, _this.startTime) || other.startTime == _this.startTime)&&(identical(other.endTime, _this.endTime) || other.endTime == _this.endTime)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.callDetails, _this.callDetails) || other.callDetails == _this.callDetails));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ScheduledCallDto;
  return Object.hash(runtimeType,_this.callDate,_this.startTime,_this.endTime,_this.description,_this.callDetails);
}

@override
String toString() {
  final _this = this as ScheduledCallDto;
  return 'ScheduledCallDto(callDate: ${_this.callDate}, startTime: ${_this.startTime}, endTime: ${_this.endTime}, description: ${_this.description}, callDetails: ${_this.callDetails})';
}


}

/// @nodoc
abstract mixin class $ScheduledCallDtoCopyWith<$Res>  {
  factory $ScheduledCallDtoCopyWith(ScheduledCallDto value, $Res Function(ScheduledCallDto) _then) = _$ScheduledCallDtoCopyWithImpl;
@useResult
$Res call({
 String callDate, String startTime, String endTime, String? description,@JsonKey(name: 'call') ScheduleCallResponseDto callDetails
});


$ScheduleCallResponseDtoCopyWith<$Res> get callDetails;

}
/// @nodoc
class _$ScheduledCallDtoCopyWithImpl<$Res>
    implements $ScheduledCallDtoCopyWith<$Res> {
  _$ScheduledCallDtoCopyWithImpl(this._self, this._then);

  final ScheduledCallDto _self;
  final $Res Function(ScheduledCallDto) _then;

/// Create a copy of ScheduledCallDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? callDate = null,Object? startTime = null,Object? endTime = null,Object? description = freezed,Object? callDetails = null,}) {
  return _then(ScheduledCallDto(
callDate: null == callDate ? _self.callDate : callDate // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,callDetails: null == callDetails ? _self.callDetails : callDetails // ignore: cast_nullable_to_non_nullable
as ScheduleCallResponseDto,
  ));
}
/// Create a copy of ScheduledCallDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScheduleCallResponseDtoCopyWith<$Res> get callDetails {
  
  return $ScheduleCallResponseDtoCopyWith<$Res>(_self.callDetails, (value) {
    return _then(_self.copyWith(callDetails: value));
  });
}
}


/// Adds pattern-matching-related methods to [ScheduledCallDto].
extension ScheduledCallDtoPatterns on ScheduledCallDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScheduledCallDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScheduledCallDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScheduledCallDto value)  $default,){
final _that = this;
switch (_that) {
case _ScheduledCallDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScheduledCallDto value)?  $default,){
final _that = this;
switch (_that) {
case _ScheduledCallDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String callDate,  String startTime,  String endTime,  String? description, @JsonKey(name: 'call')  ScheduleCallResponseDto callDetails)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScheduledCallDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String callDate,  String startTime,  String endTime,  String? description, @JsonKey(name: 'call')  ScheduleCallResponseDto callDetails)  $default,) {final _that = this;
switch (_that) {
case _ScheduledCallDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String callDate,  String startTime,  String endTime,  String? description, @JsonKey(name: 'call')  ScheduleCallResponseDto callDetails)?  $default,) {final _that = this;
switch (_that) {
case _ScheduledCallDto() when $default != null:
return $default(_that.callDate,_that.startTime,_that.endTime,_that.description,_that.callDetails);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _ScheduledCallDto extends ScheduledCallDto {
  const _ScheduledCallDto({required this.callDate, required this.startTime, required this.endTime, this.description, @JsonKey(name: 'call') required this.callDetails}): super._();
  factory _ScheduledCallDto.fromJson(Map<String, dynamic> json) => _$ScheduledCallDtoFromJson(json);

@override final  String callDate;
@override final  String startTime;
@override final  String endTime;
@override final  String? description;
@override@JsonKey(name: 'call') final  ScheduleCallResponseDto callDetails;

/// Create a copy of ScheduledCallDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScheduledCallDtoCopyWith<_ScheduledCallDto> get copyWith => __$ScheduledCallDtoCopyWithImpl<_ScheduledCallDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScheduledCallDto&&(identical(other.callDate, callDate) || other.callDate == callDate)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.description, description) || other.description == description)&&(identical(other.callDetails, callDetails) || other.callDetails == callDetails));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,callDate,startTime,endTime,description,callDetails);
}

@override
String toString() {
    return 'ScheduledCallDto(callDate: $callDate, startTime: $startTime, endTime: $endTime, description: $description, callDetails: $callDetails)';
}


}

/// @nodoc
abstract mixin class _$ScheduledCallDtoCopyWith<$Res> implements $ScheduledCallDtoCopyWith<$Res> {
  factory _$ScheduledCallDtoCopyWith(_ScheduledCallDto value, $Res Function(_ScheduledCallDto) _then) = __$ScheduledCallDtoCopyWithImpl;
@override @useResult
$Res call({
 String callDate, String startTime, String endTime, String? description,@JsonKey(name: 'call') ScheduleCallResponseDto callDetails
});


@override $ScheduleCallResponseDtoCopyWith<$Res> get callDetails;

}
/// @nodoc
class __$ScheduledCallDtoCopyWithImpl<$Res>
    implements _$ScheduledCallDtoCopyWith<$Res> {
  __$ScheduledCallDtoCopyWithImpl(this._self, this._then);

  final _ScheduledCallDto _self;
  final $Res Function(_ScheduledCallDto) _then;

/// Create a copy of ScheduledCallDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? callDate = null,Object? startTime = null,Object? endTime = null,Object? description = freezed,Object? callDetails = null,}) {
  return _then(_ScheduledCallDto(
callDate: null == callDate ? _self.callDate : callDate // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,callDetails: null == callDetails ? _self.callDetails : callDetails // ignore: cast_nullable_to_non_nullable
as ScheduleCallResponseDto,
  ));
}

/// Create a copy of ScheduledCallDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScheduleCallResponseDtoCopyWith<$Res> get callDetails {
  
  return $ScheduleCallResponseDtoCopyWith<$Res>(_self.callDetails, (value) {
    return _then(_self.copyWith(callDetails: value));
  });
}
}

/// @nodoc
mixin _$ScheduleCallUserResponse {

@JsonKey(name: '_id') String get id; dynamic get image;@JsonKey(defaultValue: '') String get firstName; String? get lastName;
/// Create a copy of ScheduleCallUserResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScheduleCallUserResponseCopyWith<ScheduleCallUserResponse> get copyWith => _$ScheduleCallUserResponseCopyWithImpl<ScheduleCallUserResponse>(this as ScheduleCallUserResponse, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ScheduleCallUserResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScheduleCallUserResponse&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.image, _this.image)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName));
}


@override
int get hashCode {
  final _this = this as ScheduleCallUserResponse;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.image),_this.firstName,_this.lastName);
}

@override
String toString() {
  final _this = this as ScheduleCallUserResponse;
  return 'ScheduleCallUserResponse(id: ${_this.id}, image: ${_this.image}, firstName: ${_this.firstName}, lastName: ${_this.lastName})';
}


}

/// @nodoc
abstract mixin class $ScheduleCallUserResponseCopyWith<$Res>  {
  factory $ScheduleCallUserResponseCopyWith(ScheduleCallUserResponse value, $Res Function(ScheduleCallUserResponse) _then) = _$ScheduleCallUserResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '_id') String id, dynamic image,@JsonKey(defaultValue: '') String firstName, String? lastName
});




}
/// @nodoc
class _$ScheduleCallUserResponseCopyWithImpl<$Res>
    implements $ScheduleCallUserResponseCopyWith<$Res> {
  _$ScheduleCallUserResponseCopyWithImpl(this._self, this._then);

  final ScheduleCallUserResponse _self;
  final $Res Function(ScheduleCallUserResponse) _then;

/// Create a copy of ScheduleCallUserResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? image = freezed,Object? firstName = null,Object? lastName = freezed,}) {
  return _then(ScheduleCallUserResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as dynamic,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ScheduleCallUserResponse].
extension ScheduleCallUserResponsePatterns on ScheduleCallUserResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScheduleCallUserResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScheduleCallUserResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScheduleCallUserResponse value)  $default,){
final _that = this;
switch (_that) {
case _ScheduleCallUserResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScheduleCallUserResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ScheduleCallUserResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id,  dynamic image, @JsonKey(defaultValue: '')  String firstName,  String? lastName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScheduleCallUserResponse() when $default != null:
return $default(_that.id,_that.image,_that.firstName,_that.lastName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id,  dynamic image, @JsonKey(defaultValue: '')  String firstName,  String? lastName)  $default,) {final _that = this;
switch (_that) {
case _ScheduleCallUserResponse():
return $default(_that.id,_that.image,_that.firstName,_that.lastName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '_id')  String id,  dynamic image, @JsonKey(defaultValue: '')  String firstName,  String? lastName)?  $default,) {final _that = this;
switch (_that) {
case _ScheduleCallUserResponse() when $default != null:
return $default(_that.id,_that.image,_that.firstName,_that.lastName);case _:
  return null;

}
}

}

/// @nodoc


class _ScheduleCallUserResponse extends ScheduleCallUserResponse {
  const _ScheduleCallUserResponse({@JsonKey(name: '_id') required this.id, this.image, @JsonKey(defaultValue: '') required this.firstName, this.lastName}): super._();
  

@override@JsonKey(name: '_id') final  String id;
@override final  dynamic image;
@override@JsonKey(defaultValue: '') final  String firstName;
@override final  String? lastName;

/// Create a copy of ScheduleCallUserResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScheduleCallUserResponseCopyWith<_ScheduleCallUserResponse> get copyWith => __$ScheduleCallUserResponseCopyWithImpl<_ScheduleCallUserResponse>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScheduleCallUserResponse&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.image, image)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(image),firstName,lastName);
}

@override
String toString() {
    return 'ScheduleCallUserResponse(id: $id, image: $image, firstName: $firstName, lastName: $lastName)';
}


}

/// @nodoc
abstract mixin class _$ScheduleCallUserResponseCopyWith<$Res> implements $ScheduleCallUserResponseCopyWith<$Res> {
  factory _$ScheduleCallUserResponseCopyWith(_ScheduleCallUserResponse value, $Res Function(_ScheduleCallUserResponse) _then) = __$ScheduleCallUserResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '_id') String id, dynamic image,@JsonKey(defaultValue: '') String firstName, String? lastName
});




}
/// @nodoc
class __$ScheduleCallUserResponseCopyWithImpl<$Res>
    implements _$ScheduleCallUserResponseCopyWith<$Res> {
  __$ScheduleCallUserResponseCopyWithImpl(this._self, this._then);

  final _ScheduleCallUserResponse _self;
  final $Res Function(_ScheduleCallUserResponse) _then;

/// Create a copy of ScheduleCallUserResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? image = freezed,Object? firstName = null,Object? lastName = freezed,}) {
  return _then(_ScheduleCallUserResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as dynamic,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$ScheduleCallResponseDto {

@JsonKey(name: '_id') String get id; dynamic get caller; dynamic get receiver; String get status; String get callType; String get channelId;
/// Create a copy of ScheduleCallResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScheduleCallResponseDtoCopyWith<ScheduleCallResponseDto> get copyWith => _$ScheduleCallResponseDtoCopyWithImpl<ScheduleCallResponseDto>(this as ScheduleCallResponseDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ScheduleCallResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScheduleCallResponseDto&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.caller, _this.caller)&&const DeepCollectionEquality().equals(other.receiver, _this.receiver)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.callType, _this.callType) || other.callType == _this.callType)&&(identical(other.channelId, _this.channelId) || other.channelId == _this.channelId));
}


@override
int get hashCode {
  final _this = this as ScheduleCallResponseDto;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.caller),const DeepCollectionEquality().hash(_this.receiver),_this.status,_this.callType,_this.channelId);
}

@override
String toString() {
  final _this = this as ScheduleCallResponseDto;
  return 'ScheduleCallResponseDto(id: ${_this.id}, caller: ${_this.caller}, receiver: ${_this.receiver}, status: ${_this.status}, callType: ${_this.callType}, channelId: ${_this.channelId})';
}


}

/// @nodoc
abstract mixin class $ScheduleCallResponseDtoCopyWith<$Res>  {
  factory $ScheduleCallResponseDtoCopyWith(ScheduleCallResponseDto value, $Res Function(ScheduleCallResponseDto) _then) = _$ScheduleCallResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '_id') String id, dynamic caller, dynamic receiver, String status, String callType, String channelId
});




}
/// @nodoc
class _$ScheduleCallResponseDtoCopyWithImpl<$Res>
    implements $ScheduleCallResponseDtoCopyWith<$Res> {
  _$ScheduleCallResponseDtoCopyWithImpl(this._self, this._then);

  final ScheduleCallResponseDto _self;
  final $Res Function(ScheduleCallResponseDto) _then;

/// Create a copy of ScheduleCallResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? caller = freezed,Object? receiver = freezed,Object? status = null,Object? callType = null,Object? channelId = null,}) {
  return _then(ScheduleCallResponseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,caller: freezed == caller ? _self.caller : caller // ignore: cast_nullable_to_non_nullable
as dynamic,receiver: freezed == receiver ? _self.receiver : receiver // ignore: cast_nullable_to_non_nullable
as dynamic,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,callType: null == callType ? _self.callType : callType // ignore: cast_nullable_to_non_nullable
as String,channelId: null == channelId ? _self.channelId : channelId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ScheduleCallResponseDto].
extension ScheduleCallResponseDtoPatterns on ScheduleCallResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScheduleCallResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScheduleCallResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScheduleCallResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _ScheduleCallResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScheduleCallResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ScheduleCallResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id,  dynamic caller,  dynamic receiver,  String status,  String callType,  String channelId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScheduleCallResponseDto() when $default != null:
return $default(_that.id,_that.caller,_that.receiver,_that.status,_that.callType,_that.channelId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id,  dynamic caller,  dynamic receiver,  String status,  String callType,  String channelId)  $default,) {final _that = this;
switch (_that) {
case _ScheduleCallResponseDto():
return $default(_that.id,_that.caller,_that.receiver,_that.status,_that.callType,_that.channelId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '_id')  String id,  dynamic caller,  dynamic receiver,  String status,  String callType,  String channelId)?  $default,) {final _that = this;
switch (_that) {
case _ScheduleCallResponseDto() when $default != null:
return $default(_that.id,_that.caller,_that.receiver,_that.status,_that.callType,_that.channelId);case _:
  return null;

}
}

}

/// @nodoc


class _ScheduleCallResponseDto extends ScheduleCallResponseDto {
  const _ScheduleCallResponseDto({@JsonKey(name: '_id') required this.id, required this.caller, required this.receiver, required this.status, required this.callType, required this.channelId}): super._();
  

@override@JsonKey(name: '_id') final  String id;
@override final  dynamic caller;
@override final  dynamic receiver;
@override final  String status;
@override final  String callType;
@override final  String channelId;

/// Create a copy of ScheduleCallResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScheduleCallResponseDtoCopyWith<_ScheduleCallResponseDto> get copyWith => __$ScheduleCallResponseDtoCopyWithImpl<_ScheduleCallResponseDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScheduleCallResponseDto&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.caller, caller)&&const DeepCollectionEquality().equals(other.receiver, receiver)&&(identical(other.status, status) || other.status == status)&&(identical(other.callType, callType) || other.callType == callType)&&(identical(other.channelId, channelId) || other.channelId == channelId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(caller),const DeepCollectionEquality().hash(receiver),status,callType,channelId);
}

@override
String toString() {
    return 'ScheduleCallResponseDto(id: $id, caller: $caller, receiver: $receiver, status: $status, callType: $callType, channelId: $channelId)';
}


}

/// @nodoc
abstract mixin class _$ScheduleCallResponseDtoCopyWith<$Res> implements $ScheduleCallResponseDtoCopyWith<$Res> {
  factory _$ScheduleCallResponseDtoCopyWith(_ScheduleCallResponseDto value, $Res Function(_ScheduleCallResponseDto) _then) = __$ScheduleCallResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '_id') String id, dynamic caller, dynamic receiver, String status, String callType, String channelId
});




}
/// @nodoc
class __$ScheduleCallResponseDtoCopyWithImpl<$Res>
    implements _$ScheduleCallResponseDtoCopyWith<$Res> {
  __$ScheduleCallResponseDtoCopyWithImpl(this._self, this._then);

  final _ScheduleCallResponseDto _self;
  final $Res Function(_ScheduleCallResponseDto) _then;

/// Create a copy of ScheduleCallResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? caller = freezed,Object? receiver = freezed,Object? status = null,Object? callType = null,Object? channelId = null,}) {
  return _then(_ScheduleCallResponseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,caller: freezed == caller ? _self.caller : caller // ignore: cast_nullable_to_non_nullable
as dynamic,receiver: freezed == receiver ? _self.receiver : receiver // ignore: cast_nullable_to_non_nullable
as dynamic,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,callType: null == callType ? _self.callType : callType // ignore: cast_nullable_to_non_nullable
as String,channelId: null == channelId ? _self.channelId : channelId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
