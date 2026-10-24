// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weekly_challenge_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WeeklyChallengeEntity {

 String get title; int get streak; String get id; String get difficulty; int get week; DateTime get startDay; DateTime get endDay; String get goal; int get durationInMinutes; List<ChallengeTaskEntity> get tasks; ChallengeStatus get challengeStatus;
/// Create a copy of WeeklyChallengeEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeeklyChallengeEntityCopyWith<WeeklyChallengeEntity> get copyWith => _$WeeklyChallengeEntityCopyWithImpl<WeeklyChallengeEntity>(this as WeeklyChallengeEntity, _$identity);

  /// Serializes this WeeklyChallengeEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WeeklyChallengeEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeeklyChallengeEntity&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.streak, _this.streak) || other.streak == _this.streak)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.difficulty, _this.difficulty) || other.difficulty == _this.difficulty)&&(identical(other.week, _this.week) || other.week == _this.week)&&(identical(other.startDay, _this.startDay) || other.startDay == _this.startDay)&&(identical(other.endDay, _this.endDay) || other.endDay == _this.endDay)&&(identical(other.goal, _this.goal) || other.goal == _this.goal)&&(identical(other.durationInMinutes, _this.durationInMinutes) || other.durationInMinutes == _this.durationInMinutes)&&const DeepCollectionEquality().equals(other.tasks, _this.tasks)&&(identical(other.challengeStatus, _this.challengeStatus) || other.challengeStatus == _this.challengeStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WeeklyChallengeEntity;
  return Object.hash(runtimeType,_this.title,_this.streak,_this.id,_this.difficulty,_this.week,_this.startDay,_this.endDay,_this.goal,_this.durationInMinutes,const DeepCollectionEquality().hash(_this.tasks),_this.challengeStatus);
}

@override
String toString() {
  final _this = this as WeeklyChallengeEntity;
  return 'WeeklyChallengeEntity(title: ${_this.title}, streak: ${_this.streak}, id: ${_this.id}, difficulty: ${_this.difficulty}, week: ${_this.week}, startDay: ${_this.startDay}, endDay: ${_this.endDay}, goal: ${_this.goal}, durationInMinutes: ${_this.durationInMinutes}, tasks: ${_this.tasks}, challengeStatus: ${_this.challengeStatus})';
}


}

/// @nodoc
abstract mixin class $WeeklyChallengeEntityCopyWith<$Res>  {
  factory $WeeklyChallengeEntityCopyWith(WeeklyChallengeEntity value, $Res Function(WeeklyChallengeEntity) _then) = _$WeeklyChallengeEntityCopyWithImpl;
@useResult
$Res call({
 String title, int streak, String id, String difficulty, int week, DateTime startDay, DateTime endDay, String goal, int durationInMinutes, List<ChallengeTaskEntity> tasks, ChallengeStatus challengeStatus
});




}
/// @nodoc
class _$WeeklyChallengeEntityCopyWithImpl<$Res>
    implements $WeeklyChallengeEntityCopyWith<$Res> {
  _$WeeklyChallengeEntityCopyWithImpl(this._self, this._then);

  final WeeklyChallengeEntity _self;
  final $Res Function(WeeklyChallengeEntity) _then;

/// Create a copy of WeeklyChallengeEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? streak = null,Object? id = null,Object? difficulty = null,Object? week = null,Object? startDay = null,Object? endDay = null,Object? goal = null,Object? durationInMinutes = null,Object? tasks = null,Object? challengeStatus = null,}) {
  return _then(WeeklyChallengeEntity(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,week: null == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as int,startDay: null == startDay ? _self.startDay : startDay // ignore: cast_nullable_to_non_nullable
as DateTime,endDay: null == endDay ? _self.endDay : endDay // ignore: cast_nullable_to_non_nullable
as DateTime,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as String,durationInMinutes: null == durationInMinutes ? _self.durationInMinutes : durationInMinutes // ignore: cast_nullable_to_non_nullable
as int,tasks: null == tasks ? _self.tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<ChallengeTaskEntity>,challengeStatus: null == challengeStatus ? _self.challengeStatus : challengeStatus // ignore: cast_nullable_to_non_nullable
as ChallengeStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [WeeklyChallengeEntity].
extension WeeklyChallengeEntityPatterns on WeeklyChallengeEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeeklyChallengeEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeeklyChallengeEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeeklyChallengeEntity value)  $default,){
final _that = this;
switch (_that) {
case _WeeklyChallengeEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeeklyChallengeEntity value)?  $default,){
final _that = this;
switch (_that) {
case _WeeklyChallengeEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  int streak,  String id,  String difficulty,  int week,  DateTime startDay,  DateTime endDay,  String goal,  int durationInMinutes,  List<ChallengeTaskEntity> tasks,  ChallengeStatus challengeStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeeklyChallengeEntity() when $default != null:
return $default(_that.title,_that.streak,_that.id,_that.difficulty,_that.week,_that.startDay,_that.endDay,_that.goal,_that.durationInMinutes,_that.tasks,_that.challengeStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  int streak,  String id,  String difficulty,  int week,  DateTime startDay,  DateTime endDay,  String goal,  int durationInMinutes,  List<ChallengeTaskEntity> tasks,  ChallengeStatus challengeStatus)  $default,) {final _that = this;
switch (_that) {
case _WeeklyChallengeEntity():
return $default(_that.title,_that.streak,_that.id,_that.difficulty,_that.week,_that.startDay,_that.endDay,_that.goal,_that.durationInMinutes,_that.tasks,_that.challengeStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  int streak,  String id,  String difficulty,  int week,  DateTime startDay,  DateTime endDay,  String goal,  int durationInMinutes,  List<ChallengeTaskEntity> tasks,  ChallengeStatus challengeStatus)?  $default,) {final _that = this;
switch (_that) {
case _WeeklyChallengeEntity() when $default != null:
return $default(_that.title,_that.streak,_that.id,_that.difficulty,_that.week,_that.startDay,_that.endDay,_that.goal,_that.durationInMinutes,_that.tasks,_that.challengeStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WeeklyChallengeEntity extends WeeklyChallengeEntity {
  const _WeeklyChallengeEntity({required this.title, required this.streak, required this.id, required this.difficulty, required this.week, required this.startDay, required this.endDay, required this.goal, required this.durationInMinutes, required  List<ChallengeTaskEntity> tasks, required this.challengeStatus}): _tasks = tasks,super._();
  factory _WeeklyChallengeEntity.fromJson(Map<String, dynamic> json) => _$WeeklyChallengeEntityFromJson(json);

@override final  String title;
@override final  int streak;
@override final  String id;
@override final  String difficulty;
@override final  int week;
@override final  DateTime startDay;
@override final  DateTime endDay;
@override final  String goal;
@override final  int durationInMinutes;
 final  List<ChallengeTaskEntity> _tasks;
@override List<ChallengeTaskEntity> get tasks {
  if (_tasks is EqualUnmodifiableListView) return _tasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasks);
}

@override final  ChallengeStatus challengeStatus;

/// Create a copy of WeeklyChallengeEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeeklyChallengeEntityCopyWith<_WeeklyChallengeEntity> get copyWith => __$WeeklyChallengeEntityCopyWithImpl<_WeeklyChallengeEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WeeklyChallengeEntityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeeklyChallengeEntity&&(identical(other.title, title) || other.title == title)&&(identical(other.streak, streak) || other.streak == streak)&&(identical(other.id, id) || other.id == id)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.week, week) || other.week == week)&&(identical(other.startDay, startDay) || other.startDay == startDay)&&(identical(other.endDay, endDay) || other.endDay == endDay)&&(identical(other.goal, goal) || other.goal == goal)&&(identical(other.durationInMinutes, durationInMinutes) || other.durationInMinutes == durationInMinutes)&&const DeepCollectionEquality().equals(other.tasks, _tasks)&&(identical(other.challengeStatus, challengeStatus) || other.challengeStatus == challengeStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,streak,id,difficulty,week,startDay,endDay,goal,durationInMinutes,const DeepCollectionEquality().hash(_tasks),challengeStatus);
}

@override
String toString() {
    return 'WeeklyChallengeEntity(title: $title, streak: $streak, id: $id, difficulty: $difficulty, week: $week, startDay: $startDay, endDay: $endDay, goal: $goal, durationInMinutes: $durationInMinutes, tasks: $tasks, challengeStatus: $challengeStatus)';
}


}

/// @nodoc
abstract mixin class _$WeeklyChallengeEntityCopyWith<$Res> implements $WeeklyChallengeEntityCopyWith<$Res> {
  factory _$WeeklyChallengeEntityCopyWith(_WeeklyChallengeEntity value, $Res Function(_WeeklyChallengeEntity) _then) = __$WeeklyChallengeEntityCopyWithImpl;
@override @useResult
$Res call({
 String title, int streak, String id, String difficulty, int week, DateTime startDay, DateTime endDay, String goal, int durationInMinutes, List<ChallengeTaskEntity> tasks, ChallengeStatus challengeStatus
});




}
/// @nodoc
class __$WeeklyChallengeEntityCopyWithImpl<$Res>
    implements _$WeeklyChallengeEntityCopyWith<$Res> {
  __$WeeklyChallengeEntityCopyWithImpl(this._self, this._then);

  final _WeeklyChallengeEntity _self;
  final $Res Function(_WeeklyChallengeEntity) _then;

/// Create a copy of WeeklyChallengeEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? streak = null,Object? id = null,Object? difficulty = null,Object? week = null,Object? startDay = null,Object? endDay = null,Object? goal = null,Object? durationInMinutes = null,Object? tasks = null,Object? challengeStatus = null,}) {
  return _then(_WeeklyChallengeEntity(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,week: null == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as int,startDay: null == startDay ? _self.startDay : startDay // ignore: cast_nullable_to_non_nullable
as DateTime,endDay: null == endDay ? _self.endDay : endDay // ignore: cast_nullable_to_non_nullable
as DateTime,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as String,durationInMinutes: null == durationInMinutes ? _self.durationInMinutes : durationInMinutes // ignore: cast_nullable_to_non_nullable
as int,tasks: null == tasks ? _self._tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<ChallengeTaskEntity>,challengeStatus: null == challengeStatus ? _self.challengeStatus : challengeStatus // ignore: cast_nullable_to_non_nullable
as ChallengeStatus,
  ));
}


}

// dart format on
