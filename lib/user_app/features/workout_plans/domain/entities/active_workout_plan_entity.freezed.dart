// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'active_workout_plan_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ActiveWorkoutPlanEntity {

 WorkoutPlanEntity get workoutPlanEntity; int get currentDay; String get status; List<DailyWorkoutPlanEntity> get progress; int get daysCompleted;
/// Create a copy of ActiveWorkoutPlanEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActiveWorkoutPlanEntityCopyWith<ActiveWorkoutPlanEntity> get copyWith => _$ActiveWorkoutPlanEntityCopyWithImpl<ActiveWorkoutPlanEntity>(this as ActiveWorkoutPlanEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ActiveWorkoutPlanEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActiveWorkoutPlanEntity&&(identical(other.workoutPlanEntity, _this.workoutPlanEntity) || other.workoutPlanEntity == _this.workoutPlanEntity)&&(identical(other.currentDay, _this.currentDay) || other.currentDay == _this.currentDay)&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.progress, _this.progress)&&(identical(other.daysCompleted, _this.daysCompleted) || other.daysCompleted == _this.daysCompleted));
}


@override
int get hashCode {
  final _this = this as ActiveWorkoutPlanEntity;
  return Object.hash(runtimeType,_this.workoutPlanEntity,_this.currentDay,_this.status,const DeepCollectionEquality().hash(_this.progress),_this.daysCompleted);
}

@override
String toString() {
  final _this = this as ActiveWorkoutPlanEntity;
  return 'ActiveWorkoutPlanEntity(workoutPlanEntity: ${_this.workoutPlanEntity}, currentDay: ${_this.currentDay}, status: ${_this.status}, progress: ${_this.progress}, daysCompleted: ${_this.daysCompleted})';
}


}

/// @nodoc
abstract mixin class $ActiveWorkoutPlanEntityCopyWith<$Res>  {
  factory $ActiveWorkoutPlanEntityCopyWith(ActiveWorkoutPlanEntity value, $Res Function(ActiveWorkoutPlanEntity) _then) = _$ActiveWorkoutPlanEntityCopyWithImpl;
@useResult
$Res call({
 WorkoutPlanEntity workoutPlanEntity, int currentDay, String status, List<DailyWorkoutPlanEntity> progress, int daysCompleted
});


$WorkoutPlanEntityCopyWith<$Res> get workoutPlanEntity;

}
/// @nodoc
class _$ActiveWorkoutPlanEntityCopyWithImpl<$Res>
    implements $ActiveWorkoutPlanEntityCopyWith<$Res> {
  _$ActiveWorkoutPlanEntityCopyWithImpl(this._self, this._then);

  final ActiveWorkoutPlanEntity _self;
  final $Res Function(ActiveWorkoutPlanEntity) _then;

/// Create a copy of ActiveWorkoutPlanEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workoutPlanEntity = null,Object? currentDay = null,Object? status = null,Object? progress = null,Object? daysCompleted = null,}) {
  return _then(ActiveWorkoutPlanEntity(
workoutPlanEntity: null == workoutPlanEntity ? _self.workoutPlanEntity : workoutPlanEntity // ignore: cast_nullable_to_non_nullable
as WorkoutPlanEntity,currentDay: null == currentDay ? _self.currentDay : currentDay // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as List<DailyWorkoutPlanEntity>,daysCompleted: null == daysCompleted ? _self.daysCompleted : daysCompleted // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of ActiveWorkoutPlanEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkoutPlanEntityCopyWith<$Res> get workoutPlanEntity {
  
  return $WorkoutPlanEntityCopyWith<$Res>(_self.workoutPlanEntity, (value) {
    return _then(_self.copyWith(workoutPlanEntity: value));
  });
}
}


/// Adds pattern-matching-related methods to [ActiveWorkoutPlanEntity].
extension ActiveWorkoutPlanEntityPatterns on ActiveWorkoutPlanEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActiveWorkoutPlanEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActiveWorkoutPlanEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActiveWorkoutPlanEntity value)  $default,){
final _that = this;
switch (_that) {
case _ActiveWorkoutPlanEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActiveWorkoutPlanEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ActiveWorkoutPlanEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WorkoutPlanEntity workoutPlanEntity,  int currentDay,  String status,  List<DailyWorkoutPlanEntity> progress,  int daysCompleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActiveWorkoutPlanEntity() when $default != null:
return $default(_that.workoutPlanEntity,_that.currentDay,_that.status,_that.progress,_that.daysCompleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WorkoutPlanEntity workoutPlanEntity,  int currentDay,  String status,  List<DailyWorkoutPlanEntity> progress,  int daysCompleted)  $default,) {final _that = this;
switch (_that) {
case _ActiveWorkoutPlanEntity():
return $default(_that.workoutPlanEntity,_that.currentDay,_that.status,_that.progress,_that.daysCompleted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WorkoutPlanEntity workoutPlanEntity,  int currentDay,  String status,  List<DailyWorkoutPlanEntity> progress,  int daysCompleted)?  $default,) {final _that = this;
switch (_that) {
case _ActiveWorkoutPlanEntity() when $default != null:
return $default(_that.workoutPlanEntity,_that.currentDay,_that.status,_that.progress,_that.daysCompleted);case _:
  return null;

}
}

}

/// @nodoc


class _ActiveWorkoutPlanEntity implements ActiveWorkoutPlanEntity {
  const _ActiveWorkoutPlanEntity({required this.workoutPlanEntity, required this.currentDay, required this.status, required  List<DailyWorkoutPlanEntity> progress, required this.daysCompleted}): _progress = progress;
  

@override final  WorkoutPlanEntity workoutPlanEntity;
@override final  int currentDay;
@override final  String status;
 final  List<DailyWorkoutPlanEntity> _progress;
@override List<DailyWorkoutPlanEntity> get progress {
  if (_progress is EqualUnmodifiableListView) return _progress;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_progress);
}

@override final  int daysCompleted;

/// Create a copy of ActiveWorkoutPlanEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActiveWorkoutPlanEntityCopyWith<_ActiveWorkoutPlanEntity> get copyWith => __$ActiveWorkoutPlanEntityCopyWithImpl<_ActiveWorkoutPlanEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActiveWorkoutPlanEntity&&(identical(other.workoutPlanEntity, workoutPlanEntity) || other.workoutPlanEntity == workoutPlanEntity)&&(identical(other.currentDay, currentDay) || other.currentDay == currentDay)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.progress, _progress)&&(identical(other.daysCompleted, daysCompleted) || other.daysCompleted == daysCompleted));
}


@override
int get hashCode {
    return Object.hash(runtimeType,workoutPlanEntity,currentDay,status,const DeepCollectionEquality().hash(_progress),daysCompleted);
}

@override
String toString() {
    return 'ActiveWorkoutPlanEntity(workoutPlanEntity: $workoutPlanEntity, currentDay: $currentDay, status: $status, progress: $progress, daysCompleted: $daysCompleted)';
}


}

/// @nodoc
abstract mixin class _$ActiveWorkoutPlanEntityCopyWith<$Res> implements $ActiveWorkoutPlanEntityCopyWith<$Res> {
  factory _$ActiveWorkoutPlanEntityCopyWith(_ActiveWorkoutPlanEntity value, $Res Function(_ActiveWorkoutPlanEntity) _then) = __$ActiveWorkoutPlanEntityCopyWithImpl;
@override @useResult
$Res call({
 WorkoutPlanEntity workoutPlanEntity, int currentDay, String status, List<DailyWorkoutPlanEntity> progress, int daysCompleted
});


@override $WorkoutPlanEntityCopyWith<$Res> get workoutPlanEntity;

}
/// @nodoc
class __$ActiveWorkoutPlanEntityCopyWithImpl<$Res>
    implements _$ActiveWorkoutPlanEntityCopyWith<$Res> {
  __$ActiveWorkoutPlanEntityCopyWithImpl(this._self, this._then);

  final _ActiveWorkoutPlanEntity _self;
  final $Res Function(_ActiveWorkoutPlanEntity) _then;

/// Create a copy of ActiveWorkoutPlanEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workoutPlanEntity = null,Object? currentDay = null,Object? status = null,Object? progress = null,Object? daysCompleted = null,}) {
  return _then(_ActiveWorkoutPlanEntity(
workoutPlanEntity: null == workoutPlanEntity ? _self.workoutPlanEntity : workoutPlanEntity // ignore: cast_nullable_to_non_nullable
as WorkoutPlanEntity,currentDay: null == currentDay ? _self.currentDay : currentDay // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,progress: null == progress ? _self._progress : progress // ignore: cast_nullable_to_non_nullable
as List<DailyWorkoutPlanEntity>,daysCompleted: null == daysCompleted ? _self.daysCompleted : daysCompleted // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of ActiveWorkoutPlanEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkoutPlanEntityCopyWith<$Res> get workoutPlanEntity {
  
  return $WorkoutPlanEntityCopyWith<$Res>(_self.workoutPlanEntity, (value) {
    return _then(_self.copyWith(workoutPlanEntity: value));
  });
}
}

// dart format on
