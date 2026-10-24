// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'challenge_result_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChallengeResultDto {

 String get status; int get streak; int get dailyStreak; int get weeklyStreak; List<TaskDto> get tasks;
/// Create a copy of ChallengeResultDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChallengeResultDtoCopyWith<ChallengeResultDto> get copyWith => _$ChallengeResultDtoCopyWithImpl<ChallengeResultDto>(this as ChallengeResultDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChallengeResultDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChallengeResultDto&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.streak, _this.streak) || other.streak == _this.streak)&&(identical(other.dailyStreak, _this.dailyStreak) || other.dailyStreak == _this.dailyStreak)&&(identical(other.weeklyStreak, _this.weeklyStreak) || other.weeklyStreak == _this.weeklyStreak)&&const DeepCollectionEquality().equals(other.tasks, _this.tasks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChallengeResultDto;
  return Object.hash(runtimeType,_this.status,_this.streak,_this.dailyStreak,_this.weeklyStreak,const DeepCollectionEquality().hash(_this.tasks));
}

@override
String toString() {
  final _this = this as ChallengeResultDto;
  return 'ChallengeResultDto(status: ${_this.status}, streak: ${_this.streak}, dailyStreak: ${_this.dailyStreak}, weeklyStreak: ${_this.weeklyStreak}, tasks: ${_this.tasks})';
}


}

/// @nodoc
abstract mixin class $ChallengeResultDtoCopyWith<$Res>  {
  factory $ChallengeResultDtoCopyWith(ChallengeResultDto value, $Res Function(ChallengeResultDto) _then) = _$ChallengeResultDtoCopyWithImpl;
@useResult
$Res call({
 String status, int streak, int dailyStreak, int weeklyStreak, List<TaskDto> tasks
});




}
/// @nodoc
class _$ChallengeResultDtoCopyWithImpl<$Res>
    implements $ChallengeResultDtoCopyWith<$Res> {
  _$ChallengeResultDtoCopyWithImpl(this._self, this._then);

  final ChallengeResultDto _self;
  final $Res Function(ChallengeResultDto) _then;

/// Create a copy of ChallengeResultDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? streak = null,Object? dailyStreak = null,Object? weeklyStreak = null,Object? tasks = null,}) {
  return _then(ChallengeResultDto(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as int,dailyStreak: null == dailyStreak ? _self.dailyStreak : dailyStreak // ignore: cast_nullable_to_non_nullable
as int,weeklyStreak: null == weeklyStreak ? _self.weeklyStreak : weeklyStreak // ignore: cast_nullable_to_non_nullable
as int,tasks: null == tasks ? _self.tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<TaskDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ChallengeResultDto].
extension ChallengeResultDtoPatterns on ChallengeResultDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChallengeResultDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChallengeResultDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChallengeResultDto value)  $default,){
final _that = this;
switch (_that) {
case _ChallengeResultDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChallengeResultDto value)?  $default,){
final _that = this;
switch (_that) {
case _ChallengeResultDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status,  int streak,  int dailyStreak,  int weeklyStreak,  List<TaskDto> tasks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChallengeResultDto() when $default != null:
return $default(_that.status,_that.streak,_that.dailyStreak,_that.weeklyStreak,_that.tasks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status,  int streak,  int dailyStreak,  int weeklyStreak,  List<TaskDto> tasks)  $default,) {final _that = this;
switch (_that) {
case _ChallengeResultDto():
return $default(_that.status,_that.streak,_that.dailyStreak,_that.weeklyStreak,_that.tasks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status,  int streak,  int dailyStreak,  int weeklyStreak,  List<TaskDto> tasks)?  $default,) {final _that = this;
switch (_that) {
case _ChallengeResultDto() when $default != null:
return $default(_that.status,_that.streak,_that.dailyStreak,_that.weeklyStreak,_that.tasks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _ChallengeResultDto extends ChallengeResultDto {
  const _ChallengeResultDto({required this.status, required this.streak, required this.dailyStreak, required this.weeklyStreak, required  List<TaskDto> tasks}): _tasks = tasks,super._();
  factory _ChallengeResultDto.fromJson(Map<String, dynamic> json) => _$ChallengeResultDtoFromJson(json);

@override final  String status;
@override final  int streak;
@override final  int dailyStreak;
@override final  int weeklyStreak;
 final  List<TaskDto> _tasks;
@override List<TaskDto> get tasks {
  if (_tasks is EqualUnmodifiableListView) return _tasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasks);
}


/// Create a copy of ChallengeResultDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChallengeResultDtoCopyWith<_ChallengeResultDto> get copyWith => __$ChallengeResultDtoCopyWithImpl<_ChallengeResultDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChallengeResultDto&&(identical(other.status, status) || other.status == status)&&(identical(other.streak, streak) || other.streak == streak)&&(identical(other.dailyStreak, dailyStreak) || other.dailyStreak == dailyStreak)&&(identical(other.weeklyStreak, weeklyStreak) || other.weeklyStreak == weeklyStreak)&&const DeepCollectionEquality().equals(other.tasks, _tasks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,streak,dailyStreak,weeklyStreak,const DeepCollectionEquality().hash(_tasks));
}

@override
String toString() {
    return 'ChallengeResultDto(status: $status, streak: $streak, dailyStreak: $dailyStreak, weeklyStreak: $weeklyStreak, tasks: $tasks)';
}


}

/// @nodoc
abstract mixin class _$ChallengeResultDtoCopyWith<$Res> implements $ChallengeResultDtoCopyWith<$Res> {
  factory _$ChallengeResultDtoCopyWith(_ChallengeResultDto value, $Res Function(_ChallengeResultDto) _then) = __$ChallengeResultDtoCopyWithImpl;
@override @useResult
$Res call({
 String status, int streak, int dailyStreak, int weeklyStreak, List<TaskDto> tasks
});




}
/// @nodoc
class __$ChallengeResultDtoCopyWithImpl<$Res>
    implements _$ChallengeResultDtoCopyWith<$Res> {
  __$ChallengeResultDtoCopyWithImpl(this._self, this._then);

  final _ChallengeResultDto _self;
  final $Res Function(_ChallengeResultDto) _then;

/// Create a copy of ChallengeResultDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? streak = null,Object? dailyStreak = null,Object? weeklyStreak = null,Object? tasks = null,}) {
  return _then(_ChallengeResultDto(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as int,dailyStreak: null == dailyStreak ? _self.dailyStreak : dailyStreak // ignore: cast_nullable_to_non_nullable
as int,weeklyStreak: null == weeklyStreak ? _self.weeklyStreak : weeklyStreak // ignore: cast_nullable_to_non_nullable
as int,tasks: null == tasks ? _self._tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<TaskDto>,
  ));
}


}

// dart format on
