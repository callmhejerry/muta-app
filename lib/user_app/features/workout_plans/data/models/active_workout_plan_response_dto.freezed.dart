// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'active_workout_plan_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActiveWorkoutPlanResponseDto {

@JsonKey(name: '_id') String get id; String get status;@JsonKey(defaultValue: 0) int get daysCompleted;@JsonKey(name: 'planRounds') List<WorkoutPlanProgramDto> get dailyWorkoutProgress;@JsonKey(name: 'workoutPlanId') WorkoutplanResponseDto get workoutPlan;@JsonKey(fromJson: ActiveWorkoutPlanResponseDto._parseDate) DateTime get createdAt;@JsonKey(fromJson: ActiveWorkoutPlanResponseDto._parseDate) DateTime get updatedAt;@JsonKey(name: 'startDate', fromJson: ActiveWorkoutPlanResponseDto._parseLocal) DateTime get startAt;
/// Create a copy of ActiveWorkoutPlanResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActiveWorkoutPlanResponseDtoCopyWith<ActiveWorkoutPlanResponseDto> get copyWith => _$ActiveWorkoutPlanResponseDtoCopyWithImpl<ActiveWorkoutPlanResponseDto>(this as ActiveWorkoutPlanResponseDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ActiveWorkoutPlanResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActiveWorkoutPlanResponseDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.daysCompleted, _this.daysCompleted) || other.daysCompleted == _this.daysCompleted)&&const DeepCollectionEquality().equals(other.dailyWorkoutProgress, _this.dailyWorkoutProgress)&&(identical(other.workoutPlan, _this.workoutPlan) || other.workoutPlan == _this.workoutPlan)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.startAt, _this.startAt) || other.startAt == _this.startAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ActiveWorkoutPlanResponseDto;
  return Object.hash(runtimeType,_this.id,_this.status,_this.daysCompleted,const DeepCollectionEquality().hash(_this.dailyWorkoutProgress),_this.workoutPlan,_this.createdAt,_this.updatedAt,_this.startAt);
}

@override
String toString() {
  final _this = this as ActiveWorkoutPlanResponseDto;
  return 'ActiveWorkoutPlanResponseDto(id: ${_this.id}, status: ${_this.status}, daysCompleted: ${_this.daysCompleted}, dailyWorkoutProgress: ${_this.dailyWorkoutProgress}, workoutPlan: ${_this.workoutPlan}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, startAt: ${_this.startAt})';
}


}

/// @nodoc
abstract mixin class $ActiveWorkoutPlanResponseDtoCopyWith<$Res>  {
  factory $ActiveWorkoutPlanResponseDtoCopyWith(ActiveWorkoutPlanResponseDto value, $Res Function(ActiveWorkoutPlanResponseDto) _then) = _$ActiveWorkoutPlanResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '_id') String id, String status,@JsonKey(defaultValue: 0) int daysCompleted,@JsonKey(name: 'planRounds') List<WorkoutPlanProgramDto> dailyWorkoutProgress,@JsonKey(name: 'workoutPlanId') WorkoutplanResponseDto workoutPlan,@JsonKey(fromJson: ActiveWorkoutPlanResponseDto._parseDate) DateTime createdAt,@JsonKey(fromJson: ActiveWorkoutPlanResponseDto._parseDate) DateTime updatedAt,@JsonKey(name: 'startDate', fromJson: ActiveWorkoutPlanResponseDto._parseLocal) DateTime startAt
});


$WorkoutplanResponseDtoCopyWith<$Res> get workoutPlan;

}
/// @nodoc
class _$ActiveWorkoutPlanResponseDtoCopyWithImpl<$Res>
    implements $ActiveWorkoutPlanResponseDtoCopyWith<$Res> {
  _$ActiveWorkoutPlanResponseDtoCopyWithImpl(this._self, this._then);

  final ActiveWorkoutPlanResponseDto _self;
  final $Res Function(ActiveWorkoutPlanResponseDto) _then;

/// Create a copy of ActiveWorkoutPlanResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? daysCompleted = null,Object? dailyWorkoutProgress = null,Object? workoutPlan = null,Object? createdAt = null,Object? updatedAt = null,Object? startAt = null,}) {
  return _then(ActiveWorkoutPlanResponseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,daysCompleted: null == daysCompleted ? _self.daysCompleted : daysCompleted // ignore: cast_nullable_to_non_nullable
as int,dailyWorkoutProgress: null == dailyWorkoutProgress ? _self.dailyWorkoutProgress : dailyWorkoutProgress // ignore: cast_nullable_to_non_nullable
as List<WorkoutPlanProgramDto>,workoutPlan: null == workoutPlan ? _self.workoutPlan : workoutPlan // ignore: cast_nullable_to_non_nullable
as WorkoutplanResponseDto,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of ActiveWorkoutPlanResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkoutplanResponseDtoCopyWith<$Res> get workoutPlan {
  
  return $WorkoutplanResponseDtoCopyWith<$Res>(_self.workoutPlan, (value) {
    return _then(_self.copyWith(workoutPlan: value));
  });
}
}


/// Adds pattern-matching-related methods to [ActiveWorkoutPlanResponseDto].
extension ActiveWorkoutPlanResponseDtoPatterns on ActiveWorkoutPlanResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActiveWorkoutPlanResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActiveWorkoutPlanResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActiveWorkoutPlanResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _ActiveWorkoutPlanResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActiveWorkoutPlanResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ActiveWorkoutPlanResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id,  String status, @JsonKey(defaultValue: 0)  int daysCompleted, @JsonKey(name: 'planRounds')  List<WorkoutPlanProgramDto> dailyWorkoutProgress, @JsonKey(name: 'workoutPlanId')  WorkoutplanResponseDto workoutPlan, @JsonKey(fromJson: ActiveWorkoutPlanResponseDto._parseDate)  DateTime createdAt, @JsonKey(fromJson: ActiveWorkoutPlanResponseDto._parseDate)  DateTime updatedAt, @JsonKey(name: 'startDate', fromJson: ActiveWorkoutPlanResponseDto._parseLocal)  DateTime startAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActiveWorkoutPlanResponseDto() when $default != null:
return $default(_that.id,_that.status,_that.daysCompleted,_that.dailyWorkoutProgress,_that.workoutPlan,_that.createdAt,_that.updatedAt,_that.startAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id,  String status, @JsonKey(defaultValue: 0)  int daysCompleted, @JsonKey(name: 'planRounds')  List<WorkoutPlanProgramDto> dailyWorkoutProgress, @JsonKey(name: 'workoutPlanId')  WorkoutplanResponseDto workoutPlan, @JsonKey(fromJson: ActiveWorkoutPlanResponseDto._parseDate)  DateTime createdAt, @JsonKey(fromJson: ActiveWorkoutPlanResponseDto._parseDate)  DateTime updatedAt, @JsonKey(name: 'startDate', fromJson: ActiveWorkoutPlanResponseDto._parseLocal)  DateTime startAt)  $default,) {final _that = this;
switch (_that) {
case _ActiveWorkoutPlanResponseDto():
return $default(_that.id,_that.status,_that.daysCompleted,_that.dailyWorkoutProgress,_that.workoutPlan,_that.createdAt,_that.updatedAt,_that.startAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '_id')  String id,  String status, @JsonKey(defaultValue: 0)  int daysCompleted, @JsonKey(name: 'planRounds')  List<WorkoutPlanProgramDto> dailyWorkoutProgress, @JsonKey(name: 'workoutPlanId')  WorkoutplanResponseDto workoutPlan, @JsonKey(fromJson: ActiveWorkoutPlanResponseDto._parseDate)  DateTime createdAt, @JsonKey(fromJson: ActiveWorkoutPlanResponseDto._parseDate)  DateTime updatedAt, @JsonKey(name: 'startDate', fromJson: ActiveWorkoutPlanResponseDto._parseLocal)  DateTime startAt)?  $default,) {final _that = this;
switch (_that) {
case _ActiveWorkoutPlanResponseDto() when $default != null:
return $default(_that.id,_that.status,_that.daysCompleted,_that.dailyWorkoutProgress,_that.workoutPlan,_that.createdAt,_that.updatedAt,_that.startAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _ActiveWorkoutPlanResponseDto extends ActiveWorkoutPlanResponseDto {
  const _ActiveWorkoutPlanResponseDto({@JsonKey(name: '_id') required this.id, required this.status, @JsonKey(defaultValue: 0) required this.daysCompleted, @JsonKey(name: 'planRounds') required  List<WorkoutPlanProgramDto> dailyWorkoutProgress, @JsonKey(name: 'workoutPlanId') required this.workoutPlan, @JsonKey(fromJson: ActiveWorkoutPlanResponseDto._parseDate) required this.createdAt, @JsonKey(fromJson: ActiveWorkoutPlanResponseDto._parseDate) required this.updatedAt, @JsonKey(name: 'startDate', fromJson: ActiveWorkoutPlanResponseDto._parseLocal) required this.startAt}): _dailyWorkoutProgress = dailyWorkoutProgress,super._();
  factory _ActiveWorkoutPlanResponseDto.fromJson(Map<String, dynamic> json) => _$ActiveWorkoutPlanResponseDtoFromJson(json);

@override@JsonKey(name: '_id') final  String id;
@override final  String status;
@override@JsonKey(defaultValue: 0) final  int daysCompleted;
 final  List<WorkoutPlanProgramDto> _dailyWorkoutProgress;
@override@JsonKey(name: 'planRounds') List<WorkoutPlanProgramDto> get dailyWorkoutProgress {
  if (_dailyWorkoutProgress is EqualUnmodifiableListView) return _dailyWorkoutProgress;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dailyWorkoutProgress);
}

@override@JsonKey(name: 'workoutPlanId') final  WorkoutplanResponseDto workoutPlan;
@override@JsonKey(fromJson: ActiveWorkoutPlanResponseDto._parseDate) final  DateTime createdAt;
@override@JsonKey(fromJson: ActiveWorkoutPlanResponseDto._parseDate) final  DateTime updatedAt;
@override@JsonKey(name: 'startDate', fromJson: ActiveWorkoutPlanResponseDto._parseLocal) final  DateTime startAt;

/// Create a copy of ActiveWorkoutPlanResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActiveWorkoutPlanResponseDtoCopyWith<_ActiveWorkoutPlanResponseDto> get copyWith => __$ActiveWorkoutPlanResponseDtoCopyWithImpl<_ActiveWorkoutPlanResponseDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActiveWorkoutPlanResponseDto&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.daysCompleted, daysCompleted) || other.daysCompleted == daysCompleted)&&const DeepCollectionEquality().equals(other.dailyWorkoutProgress, _dailyWorkoutProgress)&&(identical(other.workoutPlan, workoutPlan) || other.workoutPlan == workoutPlan)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.startAt, startAt) || other.startAt == startAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,status,daysCompleted,const DeepCollectionEquality().hash(_dailyWorkoutProgress),workoutPlan,createdAt,updatedAt,startAt);
}

@override
String toString() {
    return 'ActiveWorkoutPlanResponseDto(id: $id, status: $status, daysCompleted: $daysCompleted, dailyWorkoutProgress: $dailyWorkoutProgress, workoutPlan: $workoutPlan, createdAt: $createdAt, updatedAt: $updatedAt, startAt: $startAt)';
}


}

/// @nodoc
abstract mixin class _$ActiveWorkoutPlanResponseDtoCopyWith<$Res> implements $ActiveWorkoutPlanResponseDtoCopyWith<$Res> {
  factory _$ActiveWorkoutPlanResponseDtoCopyWith(_ActiveWorkoutPlanResponseDto value, $Res Function(_ActiveWorkoutPlanResponseDto) _then) = __$ActiveWorkoutPlanResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '_id') String id, String status,@JsonKey(defaultValue: 0) int daysCompleted,@JsonKey(name: 'planRounds') List<WorkoutPlanProgramDto> dailyWorkoutProgress,@JsonKey(name: 'workoutPlanId') WorkoutplanResponseDto workoutPlan,@JsonKey(fromJson: ActiveWorkoutPlanResponseDto._parseDate) DateTime createdAt,@JsonKey(fromJson: ActiveWorkoutPlanResponseDto._parseDate) DateTime updatedAt,@JsonKey(name: 'startDate', fromJson: ActiveWorkoutPlanResponseDto._parseLocal) DateTime startAt
});


@override $WorkoutplanResponseDtoCopyWith<$Res> get workoutPlan;

}
/// @nodoc
class __$ActiveWorkoutPlanResponseDtoCopyWithImpl<$Res>
    implements _$ActiveWorkoutPlanResponseDtoCopyWith<$Res> {
  __$ActiveWorkoutPlanResponseDtoCopyWithImpl(this._self, this._then);

  final _ActiveWorkoutPlanResponseDto _self;
  final $Res Function(_ActiveWorkoutPlanResponseDto) _then;

/// Create a copy of ActiveWorkoutPlanResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? daysCompleted = null,Object? dailyWorkoutProgress = null,Object? workoutPlan = null,Object? createdAt = null,Object? updatedAt = null,Object? startAt = null,}) {
  return _then(_ActiveWorkoutPlanResponseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,daysCompleted: null == daysCompleted ? _self.daysCompleted : daysCompleted // ignore: cast_nullable_to_non_nullable
as int,dailyWorkoutProgress: null == dailyWorkoutProgress ? _self._dailyWorkoutProgress : dailyWorkoutProgress // ignore: cast_nullable_to_non_nullable
as List<WorkoutPlanProgramDto>,workoutPlan: null == workoutPlan ? _self.workoutPlan : workoutPlan // ignore: cast_nullable_to_non_nullable
as WorkoutplanResponseDto,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of ActiveWorkoutPlanResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkoutplanResponseDtoCopyWith<$Res> get workoutPlan {
  
  return $WorkoutplanResponseDtoCopyWith<$Res>(_self.workoutPlan, (value) {
    return _then(_self.copyWith(workoutPlan: value));
  });
}
}

// dart format on
