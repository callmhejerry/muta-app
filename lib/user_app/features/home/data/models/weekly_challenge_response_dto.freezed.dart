// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weekly_challenge_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WeeklyChallengeResponseDto {

 WeeklyChallengeDto? get weeklyChallenge; int get dailyStreak; int get weeklyStreak;
/// Create a copy of WeeklyChallengeResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeeklyChallengeResponseDtoCopyWith<WeeklyChallengeResponseDto> get copyWith => _$WeeklyChallengeResponseDtoCopyWithImpl<WeeklyChallengeResponseDto>(this as WeeklyChallengeResponseDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WeeklyChallengeResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeeklyChallengeResponseDto&&(identical(other.weeklyChallenge, _this.weeklyChallenge) || other.weeklyChallenge == _this.weeklyChallenge)&&(identical(other.dailyStreak, _this.dailyStreak) || other.dailyStreak == _this.dailyStreak)&&(identical(other.weeklyStreak, _this.weeklyStreak) || other.weeklyStreak == _this.weeklyStreak));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WeeklyChallengeResponseDto;
  return Object.hash(runtimeType,_this.weeklyChallenge,_this.dailyStreak,_this.weeklyStreak);
}

@override
String toString() {
  final _this = this as WeeklyChallengeResponseDto;
  return 'WeeklyChallengeResponseDto(weeklyChallenge: ${_this.weeklyChallenge}, dailyStreak: ${_this.dailyStreak}, weeklyStreak: ${_this.weeklyStreak})';
}


}

/// @nodoc
abstract mixin class $WeeklyChallengeResponseDtoCopyWith<$Res>  {
  factory $WeeklyChallengeResponseDtoCopyWith(WeeklyChallengeResponseDto value, $Res Function(WeeklyChallengeResponseDto) _then) = _$WeeklyChallengeResponseDtoCopyWithImpl;
@useResult
$Res call({
 WeeklyChallengeDto? weeklyChallenge, int dailyStreak, int weeklyStreak
});


$WeeklyChallengeDtoCopyWith<$Res>? get weeklyChallenge;

}
/// @nodoc
class _$WeeklyChallengeResponseDtoCopyWithImpl<$Res>
    implements $WeeklyChallengeResponseDtoCopyWith<$Res> {
  _$WeeklyChallengeResponseDtoCopyWithImpl(this._self, this._then);

  final WeeklyChallengeResponseDto _self;
  final $Res Function(WeeklyChallengeResponseDto) _then;

/// Create a copy of WeeklyChallengeResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? weeklyChallenge = freezed,Object? dailyStreak = null,Object? weeklyStreak = null,}) {
  return _then(WeeklyChallengeResponseDto(
weeklyChallenge: freezed == weeklyChallenge ? _self.weeklyChallenge : weeklyChallenge // ignore: cast_nullable_to_non_nullable
as WeeklyChallengeDto?,dailyStreak: null == dailyStreak ? _self.dailyStreak : dailyStreak // ignore: cast_nullable_to_non_nullable
as int,weeklyStreak: null == weeklyStreak ? _self.weeklyStreak : weeklyStreak // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of WeeklyChallengeResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WeeklyChallengeDtoCopyWith<$Res>? get weeklyChallenge {
    if (_self.weeklyChallenge == null) {
    return null;
  }

  return $WeeklyChallengeDtoCopyWith<$Res>(_self.weeklyChallenge!, (value) {
    return _then(_self.copyWith(weeklyChallenge: value));
  });
}
}


/// Adds pattern-matching-related methods to [WeeklyChallengeResponseDto].
extension WeeklyChallengeResponseDtoPatterns on WeeklyChallengeResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeeklyChallengeResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeeklyChallengeResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeeklyChallengeResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _WeeklyChallengeResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeeklyChallengeResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _WeeklyChallengeResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WeeklyChallengeDto? weeklyChallenge,  int dailyStreak,  int weeklyStreak)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeeklyChallengeResponseDto() when $default != null:
return $default(_that.weeklyChallenge,_that.dailyStreak,_that.weeklyStreak);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WeeklyChallengeDto? weeklyChallenge,  int dailyStreak,  int weeklyStreak)  $default,) {final _that = this;
switch (_that) {
case _WeeklyChallengeResponseDto():
return $default(_that.weeklyChallenge,_that.dailyStreak,_that.weeklyStreak);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WeeklyChallengeDto? weeklyChallenge,  int dailyStreak,  int weeklyStreak)?  $default,) {final _that = this;
switch (_that) {
case _WeeklyChallengeResponseDto() when $default != null:
return $default(_that.weeklyChallenge,_that.dailyStreak,_that.weeklyStreak);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _WeeklyChallengeResponseDto extends WeeklyChallengeResponseDto {
  const _WeeklyChallengeResponseDto({this.weeklyChallenge, required this.dailyStreak, required this.weeklyStreak}): super._();
  factory _WeeklyChallengeResponseDto.fromJson(Map<String, dynamic> json) => _$WeeklyChallengeResponseDtoFromJson(json);

@override final  WeeklyChallengeDto? weeklyChallenge;
@override final  int dailyStreak;
@override final  int weeklyStreak;

/// Create a copy of WeeklyChallengeResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeeklyChallengeResponseDtoCopyWith<_WeeklyChallengeResponseDto> get copyWith => __$WeeklyChallengeResponseDtoCopyWithImpl<_WeeklyChallengeResponseDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeeklyChallengeResponseDto&&(identical(other.weeklyChallenge, weeklyChallenge) || other.weeklyChallenge == weeklyChallenge)&&(identical(other.dailyStreak, dailyStreak) || other.dailyStreak == dailyStreak)&&(identical(other.weeklyStreak, weeklyStreak) || other.weeklyStreak == weeklyStreak));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,weeklyChallenge,dailyStreak,weeklyStreak);
}

@override
String toString() {
    return 'WeeklyChallengeResponseDto(weeklyChallenge: $weeklyChallenge, dailyStreak: $dailyStreak, weeklyStreak: $weeklyStreak)';
}


}

/// @nodoc
abstract mixin class _$WeeklyChallengeResponseDtoCopyWith<$Res> implements $WeeklyChallengeResponseDtoCopyWith<$Res> {
  factory _$WeeklyChallengeResponseDtoCopyWith(_WeeklyChallengeResponseDto value, $Res Function(_WeeklyChallengeResponseDto) _then) = __$WeeklyChallengeResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 WeeklyChallengeDto? weeklyChallenge, int dailyStreak, int weeklyStreak
});


@override $WeeklyChallengeDtoCopyWith<$Res>? get weeklyChallenge;

}
/// @nodoc
class __$WeeklyChallengeResponseDtoCopyWithImpl<$Res>
    implements _$WeeklyChallengeResponseDtoCopyWith<$Res> {
  __$WeeklyChallengeResponseDtoCopyWithImpl(this._self, this._then);

  final _WeeklyChallengeResponseDto _self;
  final $Res Function(_WeeklyChallengeResponseDto) _then;

/// Create a copy of WeeklyChallengeResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? weeklyChallenge = freezed,Object? dailyStreak = null,Object? weeklyStreak = null,}) {
  return _then(_WeeklyChallengeResponseDto(
weeklyChallenge: freezed == weeklyChallenge ? _self.weeklyChallenge : weeklyChallenge // ignore: cast_nullable_to_non_nullable
as WeeklyChallengeDto?,dailyStreak: null == dailyStreak ? _self.dailyStreak : dailyStreak // ignore: cast_nullable_to_non_nullable
as int,weeklyStreak: null == weeklyStreak ? _self.weeklyStreak : weeklyStreak // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of WeeklyChallengeResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WeeklyChallengeDtoCopyWith<$Res>? get weeklyChallenge {
    if (_self.weeklyChallenge == null) {
    return null;
  }

  return $WeeklyChallengeDtoCopyWith<$Res>(_self.weeklyChallenge!, (value) {
    return _then(_self.copyWith(weeklyChallenge: value));
  });
}
}


/// @nodoc
mixin _$WeeklyChallengeDto {

 String get status;@JsonKey(name: '_id') String get id; String get title; String get goal; int get duration; String get durationUnit; String get type; String get difficulty; List<TaskDto> get tasks; String get startDate; String get createdAt; String get updatedAt; String get endDate; int get weeklyCount;@JsonKey(name: '__v') int get v;
/// Create a copy of WeeklyChallengeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeeklyChallengeDtoCopyWith<WeeklyChallengeDto> get copyWith => _$WeeklyChallengeDtoCopyWithImpl<WeeklyChallengeDto>(this as WeeklyChallengeDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WeeklyChallengeDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeeklyChallengeDto&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.goal, _this.goal) || other.goal == _this.goal)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.durationUnit, _this.durationUnit) || other.durationUnit == _this.durationUnit)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.difficulty, _this.difficulty) || other.difficulty == _this.difficulty)&&const DeepCollectionEquality().equals(other.tasks, _this.tasks)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.weeklyCount, _this.weeklyCount) || other.weeklyCount == _this.weeklyCount)&&(identical(other.v, _this.v) || other.v == _this.v));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WeeklyChallengeDto;
  return Object.hash(runtimeType,_this.status,_this.id,_this.title,_this.goal,_this.duration,_this.durationUnit,_this.type,_this.difficulty,const DeepCollectionEquality().hash(_this.tasks),_this.startDate,_this.createdAt,_this.updatedAt,_this.endDate,_this.weeklyCount,_this.v);
}

@override
String toString() {
  final _this = this as WeeklyChallengeDto;
  return 'WeeklyChallengeDto(status: ${_this.status}, id: ${_this.id}, title: ${_this.title}, goal: ${_this.goal}, duration: ${_this.duration}, durationUnit: ${_this.durationUnit}, type: ${_this.type}, difficulty: ${_this.difficulty}, tasks: ${_this.tasks}, startDate: ${_this.startDate}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, endDate: ${_this.endDate}, weeklyCount: ${_this.weeklyCount}, v: ${_this.v})';
}


}

/// @nodoc
abstract mixin class $WeeklyChallengeDtoCopyWith<$Res>  {
  factory $WeeklyChallengeDtoCopyWith(WeeklyChallengeDto value, $Res Function(WeeklyChallengeDto) _then) = _$WeeklyChallengeDtoCopyWithImpl;
@useResult
$Res call({
 String status,@JsonKey(name: '_id') String id, String title, String goal, int duration, String durationUnit, String type, String difficulty, List<TaskDto> tasks, String startDate, String createdAt, String updatedAt, String endDate, int weeklyCount,@JsonKey(name: '__v') int v
});




}
/// @nodoc
class _$WeeklyChallengeDtoCopyWithImpl<$Res>
    implements $WeeklyChallengeDtoCopyWith<$Res> {
  _$WeeklyChallengeDtoCopyWithImpl(this._self, this._then);

  final WeeklyChallengeDto _self;
  final $Res Function(WeeklyChallengeDto) _then;

/// Create a copy of WeeklyChallengeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? id = null,Object? title = null,Object? goal = null,Object? duration = null,Object? durationUnit = null,Object? type = null,Object? difficulty = null,Object? tasks = null,Object? startDate = null,Object? createdAt = null,Object? updatedAt = null,Object? endDate = null,Object? weeklyCount = null,Object? v = null,}) {
  return _then(WeeklyChallengeDto(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,durationUnit: null == durationUnit ? _self.durationUnit : durationUnit // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,tasks: null == tasks ? _self.tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<TaskDto>,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String,weeklyCount: null == weeklyCount ? _self.weeklyCount : weeklyCount // ignore: cast_nullable_to_non_nullable
as int,v: null == v ? _self.v : v // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WeeklyChallengeDto].
extension WeeklyChallengeDtoPatterns on WeeklyChallengeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeeklyChallengeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeeklyChallengeDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeeklyChallengeDto value)  $default,){
final _that = this;
switch (_that) {
case _WeeklyChallengeDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeeklyChallengeDto value)?  $default,){
final _that = this;
switch (_that) {
case _WeeklyChallengeDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status, @JsonKey(name: '_id')  String id,  String title,  String goal,  int duration,  String durationUnit,  String type,  String difficulty,  List<TaskDto> tasks,  String startDate,  String createdAt,  String updatedAt,  String endDate,  int weeklyCount, @JsonKey(name: '__v')  int v)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeeklyChallengeDto() when $default != null:
return $default(_that.status,_that.id,_that.title,_that.goal,_that.duration,_that.durationUnit,_that.type,_that.difficulty,_that.tasks,_that.startDate,_that.createdAt,_that.updatedAt,_that.endDate,_that.weeklyCount,_that.v);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status, @JsonKey(name: '_id')  String id,  String title,  String goal,  int duration,  String durationUnit,  String type,  String difficulty,  List<TaskDto> tasks,  String startDate,  String createdAt,  String updatedAt,  String endDate,  int weeklyCount, @JsonKey(name: '__v')  int v)  $default,) {final _that = this;
switch (_that) {
case _WeeklyChallengeDto():
return $default(_that.status,_that.id,_that.title,_that.goal,_that.duration,_that.durationUnit,_that.type,_that.difficulty,_that.tasks,_that.startDate,_that.createdAt,_that.updatedAt,_that.endDate,_that.weeklyCount,_that.v);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status, @JsonKey(name: '_id')  String id,  String title,  String goal,  int duration,  String durationUnit,  String type,  String difficulty,  List<TaskDto> tasks,  String startDate,  String createdAt,  String updatedAt,  String endDate,  int weeklyCount, @JsonKey(name: '__v')  int v)?  $default,) {final _that = this;
switch (_that) {
case _WeeklyChallengeDto() when $default != null:
return $default(_that.status,_that.id,_that.title,_that.goal,_that.duration,_that.durationUnit,_that.type,_that.difficulty,_that.tasks,_that.startDate,_that.createdAt,_that.updatedAt,_that.endDate,_that.weeklyCount,_that.v);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _WeeklyChallengeDto extends WeeklyChallengeDto {
  const _WeeklyChallengeDto({required this.status, @JsonKey(name: '_id') required this.id, required this.title, required this.goal, required this.duration, required this.durationUnit, required this.type, required this.difficulty, required  List<TaskDto> tasks, required this.startDate, required this.createdAt, required this.updatedAt, required this.endDate, required this.weeklyCount, @JsonKey(name: '__v') required this.v}): _tasks = tasks,super._();
  factory _WeeklyChallengeDto.fromJson(Map<String, dynamic> json) => _$WeeklyChallengeDtoFromJson(json);

@override final  String status;
@override@JsonKey(name: '_id') final  String id;
@override final  String title;
@override final  String goal;
@override final  int duration;
@override final  String durationUnit;
@override final  String type;
@override final  String difficulty;
 final  List<TaskDto> _tasks;
@override List<TaskDto> get tasks {
  if (_tasks is EqualUnmodifiableListView) return _tasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasks);
}

@override final  String startDate;
@override final  String createdAt;
@override final  String updatedAt;
@override final  String endDate;
@override final  int weeklyCount;
@override@JsonKey(name: '__v') final  int v;

/// Create a copy of WeeklyChallengeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeeklyChallengeDtoCopyWith<_WeeklyChallengeDto> get copyWith => __$WeeklyChallengeDtoCopyWithImpl<_WeeklyChallengeDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeeklyChallengeDto&&(identical(other.status, status) || other.status == status)&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.goal, goal) || other.goal == goal)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.durationUnit, durationUnit) || other.durationUnit == durationUnit)&&(identical(other.type, type) || other.type == type)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&const DeepCollectionEquality().equals(other.tasks, _tasks)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.weeklyCount, weeklyCount) || other.weeklyCount == weeklyCount)&&(identical(other.v, v) || other.v == v));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,id,title,goal,duration,durationUnit,type,difficulty,const DeepCollectionEquality().hash(_tasks),startDate,createdAt,updatedAt,endDate,weeklyCount,v);
}

@override
String toString() {
    return 'WeeklyChallengeDto(status: $status, id: $id, title: $title, goal: $goal, duration: $duration, durationUnit: $durationUnit, type: $type, difficulty: $difficulty, tasks: $tasks, startDate: $startDate, createdAt: $createdAt, updatedAt: $updatedAt, endDate: $endDate, weeklyCount: $weeklyCount, v: $v)';
}


}

/// @nodoc
abstract mixin class _$WeeklyChallengeDtoCopyWith<$Res> implements $WeeklyChallengeDtoCopyWith<$Res> {
  factory _$WeeklyChallengeDtoCopyWith(_WeeklyChallengeDto value, $Res Function(_WeeklyChallengeDto) _then) = __$WeeklyChallengeDtoCopyWithImpl;
@override @useResult
$Res call({
 String status,@JsonKey(name: '_id') String id, String title, String goal, int duration, String durationUnit, String type, String difficulty, List<TaskDto> tasks, String startDate, String createdAt, String updatedAt, String endDate, int weeklyCount,@JsonKey(name: '__v') int v
});




}
/// @nodoc
class __$WeeklyChallengeDtoCopyWithImpl<$Res>
    implements _$WeeklyChallengeDtoCopyWith<$Res> {
  __$WeeklyChallengeDtoCopyWithImpl(this._self, this._then);

  final _WeeklyChallengeDto _self;
  final $Res Function(_WeeklyChallengeDto) _then;

/// Create a copy of WeeklyChallengeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? id = null,Object? title = null,Object? goal = null,Object? duration = null,Object? durationUnit = null,Object? type = null,Object? difficulty = null,Object? tasks = null,Object? startDate = null,Object? createdAt = null,Object? updatedAt = null,Object? endDate = null,Object? weeklyCount = null,Object? v = null,}) {
  return _then(_WeeklyChallengeDto(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,durationUnit: null == durationUnit ? _self.durationUnit : durationUnit // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,tasks: null == tasks ? _self._tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<TaskDto>,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String,weeklyCount: null == weeklyCount ? _self.weeklyCount : weeklyCount // ignore: cast_nullable_to_non_nullable
as int,v: null == v ? _self.v : v // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
