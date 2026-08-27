// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'daily_workout_plan_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DailyWorkoutPlanEntity {

 String get id; int get dayNumber; String? get dayLabel; String? get dateLabel; DateTime get date; List<WorkoutExerciseEntity> get exercises;
/// Create a copy of DailyWorkoutPlanEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyWorkoutPlanEntityCopyWith<DailyWorkoutPlanEntity> get copyWith => _$DailyWorkoutPlanEntityCopyWithImpl<DailyWorkoutPlanEntity>(this as DailyWorkoutPlanEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyWorkoutPlanEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.dayLabel, dayLabel) || other.dayLabel == dayLabel)&&(identical(other.dateLabel, dateLabel) || other.dateLabel == dateLabel)&&(identical(other.date, date) || other.date == date)&&const DeepCollectionEquality().equals(other.exercises, exercises));
}


@override
int get hashCode => Object.hash(runtimeType,id,dayNumber,dayLabel,dateLabel,date,const DeepCollectionEquality().hash(exercises));

@override
String toString() {
  return 'DailyWorkoutPlanEntity(id: $id, dayNumber: $dayNumber, dayLabel: $dayLabel, dateLabel: $dateLabel, date: $date, exercises: $exercises)';
}


}

/// @nodoc
abstract mixin class $DailyWorkoutPlanEntityCopyWith<$Res>  {
  factory $DailyWorkoutPlanEntityCopyWith(DailyWorkoutPlanEntity value, $Res Function(DailyWorkoutPlanEntity) _then) = _$DailyWorkoutPlanEntityCopyWithImpl;
@useResult
$Res call({
 String id, int dayNumber, String? dayLabel, String? dateLabel, DateTime date, List<WorkoutExerciseEntity> exercises
});




}
/// @nodoc
class _$DailyWorkoutPlanEntityCopyWithImpl<$Res>
    implements $DailyWorkoutPlanEntityCopyWith<$Res> {
  _$DailyWorkoutPlanEntityCopyWithImpl(this._self, this._then);

  final DailyWorkoutPlanEntity _self;
  final $Res Function(DailyWorkoutPlanEntity) _then;

/// Create a copy of DailyWorkoutPlanEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? dayNumber = null,Object? dayLabel = freezed,Object? dateLabel = freezed,Object? date = null,Object? exercises = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,dayLabel: freezed == dayLabel ? _self.dayLabel : dayLabel // ignore: cast_nullable_to_non_nullable
as String?,dateLabel: freezed == dateLabel ? _self.dateLabel : dateLabel // ignore: cast_nullable_to_non_nullable
as String?,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,exercises: null == exercises ? _self.exercises : exercises // ignore: cast_nullable_to_non_nullable
as List<WorkoutExerciseEntity>,
  ));
}

}


/// Adds pattern-matching-related methods to [DailyWorkoutPlanEntity].
extension DailyWorkoutPlanEntityPatterns on DailyWorkoutPlanEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyWorkoutPlanEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyWorkoutPlanEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyWorkoutPlanEntity value)  $default,){
final _that = this;
switch (_that) {
case _DailyWorkoutPlanEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyWorkoutPlanEntity value)?  $default,){
final _that = this;
switch (_that) {
case _DailyWorkoutPlanEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int dayNumber,  String? dayLabel,  String? dateLabel,  DateTime date,  List<WorkoutExerciseEntity> exercises)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyWorkoutPlanEntity() when $default != null:
return $default(_that.id,_that.dayNumber,_that.dayLabel,_that.dateLabel,_that.date,_that.exercises);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int dayNumber,  String? dayLabel,  String? dateLabel,  DateTime date,  List<WorkoutExerciseEntity> exercises)  $default,) {final _that = this;
switch (_that) {
case _DailyWorkoutPlanEntity():
return $default(_that.id,_that.dayNumber,_that.dayLabel,_that.dateLabel,_that.date,_that.exercises);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int dayNumber,  String? dayLabel,  String? dateLabel,  DateTime date,  List<WorkoutExerciseEntity> exercises)?  $default,) {final _that = this;
switch (_that) {
case _DailyWorkoutPlanEntity() when $default != null:
return $default(_that.id,_that.dayNumber,_that.dayLabel,_that.dateLabel,_that.date,_that.exercises);case _:
  return null;

}
}

}

/// @nodoc


class _DailyWorkoutPlanEntity extends DailyWorkoutPlanEntity {
  const _DailyWorkoutPlanEntity({required this.id, required this.dayNumber, required this.dayLabel, required this.dateLabel, required this.date, required final  List<WorkoutExerciseEntity> exercises}): _exercises = exercises,super._();
  

@override final  String id;
@override final  int dayNumber;
@override final  String? dayLabel;
@override final  String? dateLabel;
@override final  DateTime date;
 final  List<WorkoutExerciseEntity> _exercises;
@override List<WorkoutExerciseEntity> get exercises {
  if (_exercises is EqualUnmodifiableListView) return _exercises;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_exercises);
}


/// Create a copy of DailyWorkoutPlanEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyWorkoutPlanEntityCopyWith<_DailyWorkoutPlanEntity> get copyWith => __$DailyWorkoutPlanEntityCopyWithImpl<_DailyWorkoutPlanEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyWorkoutPlanEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.dayLabel, dayLabel) || other.dayLabel == dayLabel)&&(identical(other.dateLabel, dateLabel) || other.dateLabel == dateLabel)&&(identical(other.date, date) || other.date == date)&&const DeepCollectionEquality().equals(other._exercises, _exercises));
}


@override
int get hashCode => Object.hash(runtimeType,id,dayNumber,dayLabel,dateLabel,date,const DeepCollectionEquality().hash(_exercises));

@override
String toString() {
  return 'DailyWorkoutPlanEntity(id: $id, dayNumber: $dayNumber, dayLabel: $dayLabel, dateLabel: $dateLabel, date: $date, exercises: $exercises)';
}


}

/// @nodoc
abstract mixin class _$DailyWorkoutPlanEntityCopyWith<$Res> implements $DailyWorkoutPlanEntityCopyWith<$Res> {
  factory _$DailyWorkoutPlanEntityCopyWith(_DailyWorkoutPlanEntity value, $Res Function(_DailyWorkoutPlanEntity) _then) = __$DailyWorkoutPlanEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, int dayNumber, String? dayLabel, String? dateLabel, DateTime date, List<WorkoutExerciseEntity> exercises
});




}
/// @nodoc
class __$DailyWorkoutPlanEntityCopyWithImpl<$Res>
    implements _$DailyWorkoutPlanEntityCopyWith<$Res> {
  __$DailyWorkoutPlanEntityCopyWithImpl(this._self, this._then);

  final _DailyWorkoutPlanEntity _self;
  final $Res Function(_DailyWorkoutPlanEntity) _then;

/// Create a copy of DailyWorkoutPlanEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? dayNumber = null,Object? dayLabel = freezed,Object? dateLabel = freezed,Object? date = null,Object? exercises = null,}) {
  return _then(_DailyWorkoutPlanEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,dayLabel: freezed == dayLabel ? _self.dayLabel : dayLabel // ignore: cast_nullable_to_non_nullable
as String?,dateLabel: freezed == dateLabel ? _self.dateLabel : dateLabel // ignore: cast_nullable_to_non_nullable
as String?,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,exercises: null == exercises ? _self._exercises : exercises // ignore: cast_nullable_to_non_nullable
as List<WorkoutExerciseEntity>,
  ));
}


}

// dart format on
