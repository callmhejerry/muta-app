// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'daily_challenge_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DailyChallengeResponseDto {

 DailyChallengeDto? get dailyChallenge; int get dailyStreak; int get weeklyStreak;
/// Create a copy of DailyChallengeResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyChallengeResponseDtoCopyWith<DailyChallengeResponseDto> get copyWith => _$DailyChallengeResponseDtoCopyWithImpl<DailyChallengeResponseDto>(this as DailyChallengeResponseDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DailyChallengeResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyChallengeResponseDto&&(identical(other.dailyChallenge, _this.dailyChallenge) || other.dailyChallenge == _this.dailyChallenge)&&(identical(other.dailyStreak, _this.dailyStreak) || other.dailyStreak == _this.dailyStreak)&&(identical(other.weeklyStreak, _this.weeklyStreak) || other.weeklyStreak == _this.weeklyStreak));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DailyChallengeResponseDto;
  return Object.hash(runtimeType,_this.dailyChallenge,_this.dailyStreak,_this.weeklyStreak);
}

@override
String toString() {
  final _this = this as DailyChallengeResponseDto;
  return 'DailyChallengeResponseDto(dailyChallenge: ${_this.dailyChallenge}, dailyStreak: ${_this.dailyStreak}, weeklyStreak: ${_this.weeklyStreak})';
}


}

/// @nodoc
abstract mixin class $DailyChallengeResponseDtoCopyWith<$Res>  {
  factory $DailyChallengeResponseDtoCopyWith(DailyChallengeResponseDto value, $Res Function(DailyChallengeResponseDto) _then) = _$DailyChallengeResponseDtoCopyWithImpl;
@useResult
$Res call({
 DailyChallengeDto? dailyChallenge, int dailyStreak, int weeklyStreak
});


$DailyChallengeDtoCopyWith<$Res>? get dailyChallenge;

}
/// @nodoc
class _$DailyChallengeResponseDtoCopyWithImpl<$Res>
    implements $DailyChallengeResponseDtoCopyWith<$Res> {
  _$DailyChallengeResponseDtoCopyWithImpl(this._self, this._then);

  final DailyChallengeResponseDto _self;
  final $Res Function(DailyChallengeResponseDto) _then;

/// Create a copy of DailyChallengeResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dailyChallenge = freezed,Object? dailyStreak = null,Object? weeklyStreak = null,}) {
  return _then(DailyChallengeResponseDto(
dailyChallenge: freezed == dailyChallenge ? _self.dailyChallenge : dailyChallenge // ignore: cast_nullable_to_non_nullable
as DailyChallengeDto?,dailyStreak: null == dailyStreak ? _self.dailyStreak : dailyStreak // ignore: cast_nullable_to_non_nullable
as int,weeklyStreak: null == weeklyStreak ? _self.weeklyStreak : weeklyStreak // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of DailyChallengeResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DailyChallengeDtoCopyWith<$Res>? get dailyChallenge {
    if (_self.dailyChallenge == null) {
    return null;
  }

  return $DailyChallengeDtoCopyWith<$Res>(_self.dailyChallenge!, (value) {
    return _then(_self.copyWith(dailyChallenge: value));
  });
}
}


/// Adds pattern-matching-related methods to [DailyChallengeResponseDto].
extension DailyChallengeResponseDtoPatterns on DailyChallengeResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyChallengeResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyChallengeResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyChallengeResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _DailyChallengeResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyChallengeResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _DailyChallengeResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DailyChallengeDto? dailyChallenge,  int dailyStreak,  int weeklyStreak)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyChallengeResponseDto() when $default != null:
return $default(_that.dailyChallenge,_that.dailyStreak,_that.weeklyStreak);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DailyChallengeDto? dailyChallenge,  int dailyStreak,  int weeklyStreak)  $default,) {final _that = this;
switch (_that) {
case _DailyChallengeResponseDto():
return $default(_that.dailyChallenge,_that.dailyStreak,_that.weeklyStreak);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DailyChallengeDto? dailyChallenge,  int dailyStreak,  int weeklyStreak)?  $default,) {final _that = this;
switch (_that) {
case _DailyChallengeResponseDto() when $default != null:
return $default(_that.dailyChallenge,_that.dailyStreak,_that.weeklyStreak);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _DailyChallengeResponseDto extends DailyChallengeResponseDto {
  const _DailyChallengeResponseDto({this.dailyChallenge, required this.dailyStreak, required this.weeklyStreak}): super._();
  factory _DailyChallengeResponseDto.fromJson(Map<String, dynamic> json) => _$DailyChallengeResponseDtoFromJson(json);

@override final  DailyChallengeDto? dailyChallenge;
@override final  int dailyStreak;
@override final  int weeklyStreak;

/// Create a copy of DailyChallengeResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyChallengeResponseDtoCopyWith<_DailyChallengeResponseDto> get copyWith => __$DailyChallengeResponseDtoCopyWithImpl<_DailyChallengeResponseDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyChallengeResponseDto&&(identical(other.dailyChallenge, dailyChallenge) || other.dailyChallenge == dailyChallenge)&&(identical(other.dailyStreak, dailyStreak) || other.dailyStreak == dailyStreak)&&(identical(other.weeklyStreak, weeklyStreak) || other.weeklyStreak == weeklyStreak));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dailyChallenge,dailyStreak,weeklyStreak);
}

@override
String toString() {
    return 'DailyChallengeResponseDto(dailyChallenge: $dailyChallenge, dailyStreak: $dailyStreak, weeklyStreak: $weeklyStreak)';
}


}

/// @nodoc
abstract mixin class _$DailyChallengeResponseDtoCopyWith<$Res> implements $DailyChallengeResponseDtoCopyWith<$Res> {
  factory _$DailyChallengeResponseDtoCopyWith(_DailyChallengeResponseDto value, $Res Function(_DailyChallengeResponseDto) _then) = __$DailyChallengeResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 DailyChallengeDto? dailyChallenge, int dailyStreak, int weeklyStreak
});


@override $DailyChallengeDtoCopyWith<$Res>? get dailyChallenge;

}
/// @nodoc
class __$DailyChallengeResponseDtoCopyWithImpl<$Res>
    implements _$DailyChallengeResponseDtoCopyWith<$Res> {
  __$DailyChallengeResponseDtoCopyWithImpl(this._self, this._then);

  final _DailyChallengeResponseDto _self;
  final $Res Function(_DailyChallengeResponseDto) _then;

/// Create a copy of DailyChallengeResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dailyChallenge = freezed,Object? dailyStreak = null,Object? weeklyStreak = null,}) {
  return _then(_DailyChallengeResponseDto(
dailyChallenge: freezed == dailyChallenge ? _self.dailyChallenge : dailyChallenge // ignore: cast_nullable_to_non_nullable
as DailyChallengeDto?,dailyStreak: null == dailyStreak ? _self.dailyStreak : dailyStreak // ignore: cast_nullable_to_non_nullable
as int,weeklyStreak: null == weeklyStreak ? _self.weeklyStreak : weeklyStreak // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of DailyChallengeResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DailyChallengeDtoCopyWith<$Res>? get dailyChallenge {
    if (_self.dailyChallenge == null) {
    return null;
  }

  return $DailyChallengeDtoCopyWith<$Res>(_self.dailyChallenge!, (value) {
    return _then(_self.copyWith(dailyChallenge: value));
  });
}
}


/// @nodoc
mixin _$DailyChallengeDto {

 String get status;@JsonKey(name: '_id') String get id; String get title; String get goal; int get duration; String get durationUnit; String get type; String get difficulty; List<TaskDto> get tasks; String get startDate; String get createdAt; String get updatedAt;@JsonKey(name: '__v') int get v;
/// Create a copy of DailyChallengeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyChallengeDtoCopyWith<DailyChallengeDto> get copyWith => _$DailyChallengeDtoCopyWithImpl<DailyChallengeDto>(this as DailyChallengeDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DailyChallengeDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyChallengeDto&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.goal, _this.goal) || other.goal == _this.goal)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.durationUnit, _this.durationUnit) || other.durationUnit == _this.durationUnit)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.difficulty, _this.difficulty) || other.difficulty == _this.difficulty)&&const DeepCollectionEquality().equals(other.tasks, _this.tasks)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.v, _this.v) || other.v == _this.v));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DailyChallengeDto;
  return Object.hash(runtimeType,_this.status,_this.id,_this.title,_this.goal,_this.duration,_this.durationUnit,_this.type,_this.difficulty,const DeepCollectionEquality().hash(_this.tasks),_this.startDate,_this.createdAt,_this.updatedAt,_this.v);
}

@override
String toString() {
  final _this = this as DailyChallengeDto;
  return 'DailyChallengeDto(status: ${_this.status}, id: ${_this.id}, title: ${_this.title}, goal: ${_this.goal}, duration: ${_this.duration}, durationUnit: ${_this.durationUnit}, type: ${_this.type}, difficulty: ${_this.difficulty}, tasks: ${_this.tasks}, startDate: ${_this.startDate}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, v: ${_this.v})';
}


}

/// @nodoc
abstract mixin class $DailyChallengeDtoCopyWith<$Res>  {
  factory $DailyChallengeDtoCopyWith(DailyChallengeDto value, $Res Function(DailyChallengeDto) _then) = _$DailyChallengeDtoCopyWithImpl;
@useResult
$Res call({
 String status,@JsonKey(name: '_id') String id, String title, String goal, int duration, String durationUnit, String type, String difficulty, List<TaskDto> tasks, String startDate, String createdAt, String updatedAt,@JsonKey(name: '__v') int v
});




}
/// @nodoc
class _$DailyChallengeDtoCopyWithImpl<$Res>
    implements $DailyChallengeDtoCopyWith<$Res> {
  _$DailyChallengeDtoCopyWithImpl(this._self, this._then);

  final DailyChallengeDto _self;
  final $Res Function(DailyChallengeDto) _then;

/// Create a copy of DailyChallengeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? id = null,Object? title = null,Object? goal = null,Object? duration = null,Object? durationUnit = null,Object? type = null,Object? difficulty = null,Object? tasks = null,Object? startDate = null,Object? createdAt = null,Object? updatedAt = null,Object? v = null,}) {
  return _then(DailyChallengeDto(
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
as String,v: null == v ? _self.v : v // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DailyChallengeDto].
extension DailyChallengeDtoPatterns on DailyChallengeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyChallengeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyChallengeDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyChallengeDto value)  $default,){
final _that = this;
switch (_that) {
case _DailyChallengeDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyChallengeDto value)?  $default,){
final _that = this;
switch (_that) {
case _DailyChallengeDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status, @JsonKey(name: '_id')  String id,  String title,  String goal,  int duration,  String durationUnit,  String type,  String difficulty,  List<TaskDto> tasks,  String startDate,  String createdAt,  String updatedAt, @JsonKey(name: '__v')  int v)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyChallengeDto() when $default != null:
return $default(_that.status,_that.id,_that.title,_that.goal,_that.duration,_that.durationUnit,_that.type,_that.difficulty,_that.tasks,_that.startDate,_that.createdAt,_that.updatedAt,_that.v);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status, @JsonKey(name: '_id')  String id,  String title,  String goal,  int duration,  String durationUnit,  String type,  String difficulty,  List<TaskDto> tasks,  String startDate,  String createdAt,  String updatedAt, @JsonKey(name: '__v')  int v)  $default,) {final _that = this;
switch (_that) {
case _DailyChallengeDto():
return $default(_that.status,_that.id,_that.title,_that.goal,_that.duration,_that.durationUnit,_that.type,_that.difficulty,_that.tasks,_that.startDate,_that.createdAt,_that.updatedAt,_that.v);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status, @JsonKey(name: '_id')  String id,  String title,  String goal,  int duration,  String durationUnit,  String type,  String difficulty,  List<TaskDto> tasks,  String startDate,  String createdAt,  String updatedAt, @JsonKey(name: '__v')  int v)?  $default,) {final _that = this;
switch (_that) {
case _DailyChallengeDto() when $default != null:
return $default(_that.status,_that.id,_that.title,_that.goal,_that.duration,_that.durationUnit,_that.type,_that.difficulty,_that.tasks,_that.startDate,_that.createdAt,_that.updatedAt,_that.v);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _DailyChallengeDto extends DailyChallengeDto {
  const _DailyChallengeDto({required this.status, @JsonKey(name: '_id') required this.id, required this.title, required this.goal, required this.duration, required this.durationUnit, required this.type, required this.difficulty, required  List<TaskDto> tasks, required this.startDate, required this.createdAt, required this.updatedAt, @JsonKey(name: '__v') required this.v}): _tasks = tasks,super._();
  factory _DailyChallengeDto.fromJson(Map<String, dynamic> json) => _$DailyChallengeDtoFromJson(json);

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
@override@JsonKey(name: '__v') final  int v;

/// Create a copy of DailyChallengeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyChallengeDtoCopyWith<_DailyChallengeDto> get copyWith => __$DailyChallengeDtoCopyWithImpl<_DailyChallengeDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyChallengeDto&&(identical(other.status, status) || other.status == status)&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.goal, goal) || other.goal == goal)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.durationUnit, durationUnit) || other.durationUnit == durationUnit)&&(identical(other.type, type) || other.type == type)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&const DeepCollectionEquality().equals(other.tasks, _tasks)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.v, v) || other.v == v));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,id,title,goal,duration,durationUnit,type,difficulty,const DeepCollectionEquality().hash(_tasks),startDate,createdAt,updatedAt,v);
}

@override
String toString() {
    return 'DailyChallengeDto(status: $status, id: $id, title: $title, goal: $goal, duration: $duration, durationUnit: $durationUnit, type: $type, difficulty: $difficulty, tasks: $tasks, startDate: $startDate, createdAt: $createdAt, updatedAt: $updatedAt, v: $v)';
}


}

/// @nodoc
abstract mixin class _$DailyChallengeDtoCopyWith<$Res> implements $DailyChallengeDtoCopyWith<$Res> {
  factory _$DailyChallengeDtoCopyWith(_DailyChallengeDto value, $Res Function(_DailyChallengeDto) _then) = __$DailyChallengeDtoCopyWithImpl;
@override @useResult
$Res call({
 String status,@JsonKey(name: '_id') String id, String title, String goal, int duration, String durationUnit, String type, String difficulty, List<TaskDto> tasks, String startDate, String createdAt, String updatedAt,@JsonKey(name: '__v') int v
});




}
/// @nodoc
class __$DailyChallengeDtoCopyWithImpl<$Res>
    implements _$DailyChallengeDtoCopyWith<$Res> {
  __$DailyChallengeDtoCopyWithImpl(this._self, this._then);

  final _DailyChallengeDto _self;
  final $Res Function(_DailyChallengeDto) _then;

/// Create a copy of DailyChallengeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? id = null,Object? title = null,Object? goal = null,Object? duration = null,Object? durationUnit = null,Object? type = null,Object? difficulty = null,Object? tasks = null,Object? startDate = null,Object? createdAt = null,Object? updatedAt = null,Object? v = null,}) {
  return _then(_DailyChallengeDto(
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
as String,v: null == v ? _self.v : v // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$TaskDto {

 String get buttonLabel; String get title; String get status;@JsonKey(name: '_id') String get id;
/// Create a copy of TaskDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskDtoCopyWith<TaskDto> get copyWith => _$TaskDtoCopyWithImpl<TaskDto>(this as TaskDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TaskDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskDto&&(identical(other.buttonLabel, _this.buttonLabel) || other.buttonLabel == _this.buttonLabel)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.id, _this.id) || other.id == _this.id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TaskDto;
  return Object.hash(runtimeType,_this.buttonLabel,_this.title,_this.status,_this.id);
}

@override
String toString() {
  final _this = this as TaskDto;
  return 'TaskDto(buttonLabel: ${_this.buttonLabel}, title: ${_this.title}, status: ${_this.status}, id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $TaskDtoCopyWith<$Res>  {
  factory $TaskDtoCopyWith(TaskDto value, $Res Function(TaskDto) _then) = _$TaskDtoCopyWithImpl;
@useResult
$Res call({
 String buttonLabel, String title, String status,@JsonKey(name: '_id') String id
});




}
/// @nodoc
class _$TaskDtoCopyWithImpl<$Res>
    implements $TaskDtoCopyWith<$Res> {
  _$TaskDtoCopyWithImpl(this._self, this._then);

  final TaskDto _self;
  final $Res Function(TaskDto) _then;

/// Create a copy of TaskDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? buttonLabel = null,Object? title = null,Object? status = null,Object? id = null,}) {
  return _then(TaskDto(
buttonLabel: null == buttonLabel ? _self.buttonLabel : buttonLabel // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskDto].
extension TaskDtoPatterns on TaskDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskDto value)  $default,){
final _that = this;
switch (_that) {
case _TaskDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskDto value)?  $default,){
final _that = this;
switch (_that) {
case _TaskDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String buttonLabel,  String title,  String status, @JsonKey(name: '_id')  String id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskDto() when $default != null:
return $default(_that.buttonLabel,_that.title,_that.status,_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String buttonLabel,  String title,  String status, @JsonKey(name: '_id')  String id)  $default,) {final _that = this;
switch (_that) {
case _TaskDto():
return $default(_that.buttonLabel,_that.title,_that.status,_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String buttonLabel,  String title,  String status, @JsonKey(name: '_id')  String id)?  $default,) {final _that = this;
switch (_that) {
case _TaskDto() when $default != null:
return $default(_that.buttonLabel,_that.title,_that.status,_that.id);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _TaskDto extends TaskDto {
  const _TaskDto({required this.buttonLabel, required this.title, required this.status, @JsonKey(name: '_id') required this.id}): super._();
  factory _TaskDto.fromJson(Map<String, dynamic> json) => _$TaskDtoFromJson(json);

@override final  String buttonLabel;
@override final  String title;
@override final  String status;
@override@JsonKey(name: '_id') final  String id;

/// Create a copy of TaskDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskDtoCopyWith<_TaskDto> get copyWith => __$TaskDtoCopyWithImpl<_TaskDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskDto&&(identical(other.buttonLabel, buttonLabel) || other.buttonLabel == buttonLabel)&&(identical(other.title, title) || other.title == title)&&(identical(other.status, status) || other.status == status)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,buttonLabel,title,status,id);
}

@override
String toString() {
    return 'TaskDto(buttonLabel: $buttonLabel, title: $title, status: $status, id: $id)';
}


}

/// @nodoc
abstract mixin class _$TaskDtoCopyWith<$Res> implements $TaskDtoCopyWith<$Res> {
  factory _$TaskDtoCopyWith(_TaskDto value, $Res Function(_TaskDto) _then) = __$TaskDtoCopyWithImpl;
@override @useResult
$Res call({
 String buttonLabel, String title, String status,@JsonKey(name: '_id') String id
});




}
/// @nodoc
class __$TaskDtoCopyWithImpl<$Res>
    implements _$TaskDtoCopyWith<$Res> {
  __$TaskDtoCopyWithImpl(this._self, this._then);

  final _TaskDto _self;
  final $Res Function(_TaskDto) _then;

/// Create a copy of TaskDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? buttonLabel = null,Object? title = null,Object? status = null,Object? id = null,}) {
  return _then(_TaskDto(
buttonLabel: null == buttonLabel ? _self.buttonLabel : buttonLabel // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
