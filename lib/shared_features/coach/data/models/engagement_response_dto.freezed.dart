// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'engagement_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EngagementResponseDto {

 int get engagementsCountCalls; int get engagementsCountChats; int get unreadCount; int get totalNewChats;
/// Create a copy of EngagementResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EngagementResponseDtoCopyWith<EngagementResponseDto> get copyWith => _$EngagementResponseDtoCopyWithImpl<EngagementResponseDto>(this as EngagementResponseDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EngagementResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EngagementResponseDto&&(identical(other.engagementsCountCalls, _this.engagementsCountCalls) || other.engagementsCountCalls == _this.engagementsCountCalls)&&(identical(other.engagementsCountChats, _this.engagementsCountChats) || other.engagementsCountChats == _this.engagementsCountChats)&&(identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount)&&(identical(other.totalNewChats, _this.totalNewChats) || other.totalNewChats == _this.totalNewChats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EngagementResponseDto;
  return Object.hash(runtimeType,_this.engagementsCountCalls,_this.engagementsCountChats,_this.unreadCount,_this.totalNewChats);
}

@override
String toString() {
  final _this = this as EngagementResponseDto;
  return 'EngagementResponseDto(engagementsCountCalls: ${_this.engagementsCountCalls}, engagementsCountChats: ${_this.engagementsCountChats}, unreadCount: ${_this.unreadCount}, totalNewChats: ${_this.totalNewChats})';
}


}

/// @nodoc
abstract mixin class $EngagementResponseDtoCopyWith<$Res>  {
  factory $EngagementResponseDtoCopyWith(EngagementResponseDto value, $Res Function(EngagementResponseDto) _then) = _$EngagementResponseDtoCopyWithImpl;
@useResult
$Res call({
 int engagementsCountCalls, int engagementsCountChats, int unreadCount, int totalNewChats
});




}
/// @nodoc
class _$EngagementResponseDtoCopyWithImpl<$Res>
    implements $EngagementResponseDtoCopyWith<$Res> {
  _$EngagementResponseDtoCopyWithImpl(this._self, this._then);

  final EngagementResponseDto _self;
  final $Res Function(EngagementResponseDto) _then;

/// Create a copy of EngagementResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? engagementsCountCalls = null,Object? engagementsCountChats = null,Object? unreadCount = null,Object? totalNewChats = null,}) {
  return _then(EngagementResponseDto(
engagementsCountCalls: null == engagementsCountCalls ? _self.engagementsCountCalls : engagementsCountCalls // ignore: cast_nullable_to_non_nullable
as int,engagementsCountChats: null == engagementsCountChats ? _self.engagementsCountChats : engagementsCountChats // ignore: cast_nullable_to_non_nullable
as int,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,totalNewChats: null == totalNewChats ? _self.totalNewChats : totalNewChats // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [EngagementResponseDto].
extension EngagementResponseDtoPatterns on EngagementResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EngagementResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EngagementResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EngagementResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _EngagementResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EngagementResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _EngagementResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int engagementsCountCalls,  int engagementsCountChats,  int unreadCount,  int totalNewChats)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EngagementResponseDto() when $default != null:
return $default(_that.engagementsCountCalls,_that.engagementsCountChats,_that.unreadCount,_that.totalNewChats);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int engagementsCountCalls,  int engagementsCountChats,  int unreadCount,  int totalNewChats)  $default,) {final _that = this;
switch (_that) {
case _EngagementResponseDto():
return $default(_that.engagementsCountCalls,_that.engagementsCountChats,_that.unreadCount,_that.totalNewChats);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int engagementsCountCalls,  int engagementsCountChats,  int unreadCount,  int totalNewChats)?  $default,) {final _that = this;
switch (_that) {
case _EngagementResponseDto() when $default != null:
return $default(_that.engagementsCountCalls,_that.engagementsCountChats,_that.unreadCount,_that.totalNewChats);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _EngagementResponseDto extends EngagementResponseDto {
  const _EngagementResponseDto({required this.engagementsCountCalls, required this.engagementsCountChats, required this.unreadCount, required this.totalNewChats}): super._();
  factory _EngagementResponseDto.fromJson(Map<String, dynamic> json) => _$EngagementResponseDtoFromJson(json);

@override final  int engagementsCountCalls;
@override final  int engagementsCountChats;
@override final  int unreadCount;
@override final  int totalNewChats;

/// Create a copy of EngagementResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EngagementResponseDtoCopyWith<_EngagementResponseDto> get copyWith => __$EngagementResponseDtoCopyWithImpl<_EngagementResponseDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EngagementResponseDto&&(identical(other.engagementsCountCalls, engagementsCountCalls) || other.engagementsCountCalls == engagementsCountCalls)&&(identical(other.engagementsCountChats, engagementsCountChats) || other.engagementsCountChats == engagementsCountChats)&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount)&&(identical(other.totalNewChats, totalNewChats) || other.totalNewChats == totalNewChats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,engagementsCountCalls,engagementsCountChats,unreadCount,totalNewChats);
}

@override
String toString() {
    return 'EngagementResponseDto(engagementsCountCalls: $engagementsCountCalls, engagementsCountChats: $engagementsCountChats, unreadCount: $unreadCount, totalNewChats: $totalNewChats)';
}


}

/// @nodoc
abstract mixin class _$EngagementResponseDtoCopyWith<$Res> implements $EngagementResponseDtoCopyWith<$Res> {
  factory _$EngagementResponseDtoCopyWith(_EngagementResponseDto value, $Res Function(_EngagementResponseDto) _then) = __$EngagementResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 int engagementsCountCalls, int engagementsCountChats, int unreadCount, int totalNewChats
});




}
/// @nodoc
class __$EngagementResponseDtoCopyWithImpl<$Res>
    implements _$EngagementResponseDtoCopyWith<$Res> {
  __$EngagementResponseDtoCopyWithImpl(this._self, this._then);

  final _EngagementResponseDto _self;
  final $Res Function(_EngagementResponseDto) _then;

/// Create a copy of EngagementResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? engagementsCountCalls = null,Object? engagementsCountChats = null,Object? unreadCount = null,Object? totalNewChats = null,}) {
  return _then(_EngagementResponseDto(
engagementsCountCalls: null == engagementsCountCalls ? _self.engagementsCountCalls : engagementsCountCalls // ignore: cast_nullable_to_non_nullable
as int,engagementsCountChats: null == engagementsCountChats ? _self.engagementsCountChats : engagementsCountChats // ignore: cast_nullable_to_non_nullable
as int,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,totalNewChats: null == totalNewChats ? _self.totalNewChats : totalNewChats // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
