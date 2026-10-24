// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'log_weight_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LogWeightAndHeightResponseDto {

 dynamic get unit; dynamic get value;
/// Create a copy of LogWeightAndHeightResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogWeightAndHeightResponseDtoCopyWith<LogWeightAndHeightResponseDto> get copyWith => _$LogWeightAndHeightResponseDtoCopyWithImpl<LogWeightAndHeightResponseDto>(this as LogWeightAndHeightResponseDto, _$identity);

  /// Serializes this LogWeightAndHeightResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LogWeightAndHeightResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogWeightAndHeightResponseDto&&const DeepCollectionEquality().equals(other.unit, _this.unit)&&const DeepCollectionEquality().equals(other.value, _this.value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LogWeightAndHeightResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.unit),const DeepCollectionEquality().hash(_this.value));
}

@override
String toString() {
  final _this = this as LogWeightAndHeightResponseDto;
  return 'LogWeightAndHeightResponseDto(unit: ${_this.unit}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $LogWeightAndHeightResponseDtoCopyWith<$Res>  {
  factory $LogWeightAndHeightResponseDtoCopyWith(LogWeightAndHeightResponseDto value, $Res Function(LogWeightAndHeightResponseDto) _then) = _$LogWeightAndHeightResponseDtoCopyWithImpl;
@useResult
$Res call({
 dynamic unit, dynamic value
});




}
/// @nodoc
class _$LogWeightAndHeightResponseDtoCopyWithImpl<$Res>
    implements $LogWeightAndHeightResponseDtoCopyWith<$Res> {
  _$LogWeightAndHeightResponseDtoCopyWithImpl(this._self, this._then);

  final LogWeightAndHeightResponseDto _self;
  final $Res Function(LogWeightAndHeightResponseDto) _then;

/// Create a copy of LogWeightAndHeightResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? unit = freezed,Object? value = freezed,}) {
  return _then(LogWeightAndHeightResponseDto(
unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as dynamic,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}

}


/// Adds pattern-matching-related methods to [LogWeightAndHeightResponseDto].
extension LogWeightAndHeightResponseDtoPatterns on LogWeightAndHeightResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogWeightAndHeightResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogWeightAndHeightResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogWeightAndHeightResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _LogWeightAndHeightResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogWeightAndHeightResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _LogWeightAndHeightResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( dynamic unit,  dynamic value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogWeightAndHeightResponseDto() when $default != null:
return $default(_that.unit,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( dynamic unit,  dynamic value)  $default,) {final _that = this;
switch (_that) {
case _LogWeightAndHeightResponseDto():
return $default(_that.unit,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( dynamic unit,  dynamic value)?  $default,) {final _that = this;
switch (_that) {
case _LogWeightAndHeightResponseDto() when $default != null:
return $default(_that.unit,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LogWeightAndHeightResponseDto implements LogWeightAndHeightResponseDto {
  const _LogWeightAndHeightResponseDto({required this.unit, required this.value});
  factory _LogWeightAndHeightResponseDto.fromJson(Map<String, dynamic> json) => _$LogWeightAndHeightResponseDtoFromJson(json);

@override final  dynamic unit;
@override final  dynamic value;

/// Create a copy of LogWeightAndHeightResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogWeightAndHeightResponseDtoCopyWith<_LogWeightAndHeightResponseDto> get copyWith => __$LogWeightAndHeightResponseDtoCopyWithImpl<_LogWeightAndHeightResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LogWeightAndHeightResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogWeightAndHeightResponseDto&&const DeepCollectionEquality().equals(other.unit, unit)&&const DeepCollectionEquality().equals(other.value, value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(unit),const DeepCollectionEquality().hash(value));
}

@override
String toString() {
    return 'LogWeightAndHeightResponseDto(unit: $unit, value: $value)';
}


}

/// @nodoc
abstract mixin class _$LogWeightAndHeightResponseDtoCopyWith<$Res> implements $LogWeightAndHeightResponseDtoCopyWith<$Res> {
  factory _$LogWeightAndHeightResponseDtoCopyWith(_LogWeightAndHeightResponseDto value, $Res Function(_LogWeightAndHeightResponseDto) _then) = __$LogWeightAndHeightResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 dynamic unit, dynamic value
});




}
/// @nodoc
class __$LogWeightAndHeightResponseDtoCopyWithImpl<$Res>
    implements _$LogWeightAndHeightResponseDtoCopyWith<$Res> {
  __$LogWeightAndHeightResponseDtoCopyWithImpl(this._self, this._then);

  final _LogWeightAndHeightResponseDto _self;
  final $Res Function(_LogWeightAndHeightResponseDto) _then;

/// Create a copy of LogWeightAndHeightResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? unit = freezed,Object? value = freezed,}) {
  return _then(_LogWeightAndHeightResponseDto(
unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as dynamic,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}

// dart format on
