// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workoutplan_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WorkoutPlanProgramDto {

@JsonKey(name: '_id') String get id;@JsonKey(name: 'rounds') List<WorkoutExerciseDto> get workoutExercise; String? get dayLabel;@JsonKey(name: 'dayDate') String? get dateLabel;
/// Create a copy of WorkoutPlanProgramDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkoutPlanProgramDtoCopyWith<WorkoutPlanProgramDto> get copyWith => _$WorkoutPlanProgramDtoCopyWithImpl<WorkoutPlanProgramDto>(this as WorkoutPlanProgramDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WorkoutPlanProgramDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkoutPlanProgramDto&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.workoutExercise, _this.workoutExercise)&&(identical(other.dayLabel, _this.dayLabel) || other.dayLabel == _this.dayLabel)&&(identical(other.dateLabel, _this.dateLabel) || other.dateLabel == _this.dateLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorkoutPlanProgramDto;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.workoutExercise),_this.dayLabel,_this.dateLabel);
}

@override
String toString() {
  final _this = this as WorkoutPlanProgramDto;
  return 'WorkoutPlanProgramDto(id: ${_this.id}, workoutExercise: ${_this.workoutExercise}, dayLabel: ${_this.dayLabel}, dateLabel: ${_this.dateLabel})';
}


}

/// @nodoc
abstract mixin class $WorkoutPlanProgramDtoCopyWith<$Res>  {
  factory $WorkoutPlanProgramDtoCopyWith(WorkoutPlanProgramDto value, $Res Function(WorkoutPlanProgramDto) _then) = _$WorkoutPlanProgramDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '_id') String id,@JsonKey(name: 'rounds') List<WorkoutExerciseDto> workoutExercise, String? dayLabel,@JsonKey(name: 'dayDate') String? dateLabel
});




}
/// @nodoc
class _$WorkoutPlanProgramDtoCopyWithImpl<$Res>
    implements $WorkoutPlanProgramDtoCopyWith<$Res> {
  _$WorkoutPlanProgramDtoCopyWithImpl(this._self, this._then);

  final WorkoutPlanProgramDto _self;
  final $Res Function(WorkoutPlanProgramDto) _then;

/// Create a copy of WorkoutPlanProgramDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? workoutExercise = null,Object? dayLabel = freezed,Object? dateLabel = freezed,}) {
  return _then(WorkoutPlanProgramDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,workoutExercise: null == workoutExercise ? _self.workoutExercise : workoutExercise // ignore: cast_nullable_to_non_nullable
as List<WorkoutExerciseDto>,dayLabel: freezed == dayLabel ? _self.dayLabel : dayLabel // ignore: cast_nullable_to_non_nullable
as String?,dateLabel: freezed == dateLabel ? _self.dateLabel : dateLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkoutPlanProgramDto].
extension WorkoutPlanProgramDtoPatterns on WorkoutPlanProgramDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkoutPlanProgramDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkoutPlanProgramDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkoutPlanProgramDto value)  $default,){
final _that = this;
switch (_that) {
case _WorkoutPlanProgramDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkoutPlanProgramDto value)?  $default,){
final _that = this;
switch (_that) {
case _WorkoutPlanProgramDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id, @JsonKey(name: 'rounds')  List<WorkoutExerciseDto> workoutExercise,  String? dayLabel, @JsonKey(name: 'dayDate')  String? dateLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkoutPlanProgramDto() when $default != null:
return $default(_that.id,_that.workoutExercise,_that.dayLabel,_that.dateLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id, @JsonKey(name: 'rounds')  List<WorkoutExerciseDto> workoutExercise,  String? dayLabel, @JsonKey(name: 'dayDate')  String? dateLabel)  $default,) {final _that = this;
switch (_that) {
case _WorkoutPlanProgramDto():
return $default(_that.id,_that.workoutExercise,_that.dayLabel,_that.dateLabel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '_id')  String id, @JsonKey(name: 'rounds')  List<WorkoutExerciseDto> workoutExercise,  String? dayLabel, @JsonKey(name: 'dayDate')  String? dateLabel)?  $default,) {final _that = this;
switch (_that) {
case _WorkoutPlanProgramDto() when $default != null:
return $default(_that.id,_that.workoutExercise,_that.dayLabel,_that.dateLabel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _WorkoutPlanProgramDto extends WorkoutPlanProgramDto {
  const _WorkoutPlanProgramDto({@JsonKey(name: '_id') required this.id, @JsonKey(name: 'rounds') required  List<WorkoutExerciseDto> workoutExercise, required this.dayLabel, @JsonKey(name: 'dayDate') required this.dateLabel}): _workoutExercise = workoutExercise,super._();
  factory _WorkoutPlanProgramDto.fromJson(Map<String, dynamic> json) => _$WorkoutPlanProgramDtoFromJson(json);

@override@JsonKey(name: '_id') final  String id;
 final  List<WorkoutExerciseDto> _workoutExercise;
@override@JsonKey(name: 'rounds') List<WorkoutExerciseDto> get workoutExercise {
  if (_workoutExercise is EqualUnmodifiableListView) return _workoutExercise;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_workoutExercise);
}

@override final  String? dayLabel;
@override@JsonKey(name: 'dayDate') final  String? dateLabel;

/// Create a copy of WorkoutPlanProgramDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkoutPlanProgramDtoCopyWith<_WorkoutPlanProgramDto> get copyWith => __$WorkoutPlanProgramDtoCopyWithImpl<_WorkoutPlanProgramDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkoutPlanProgramDto&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.workoutExercise, _workoutExercise)&&(identical(other.dayLabel, dayLabel) || other.dayLabel == dayLabel)&&(identical(other.dateLabel, dateLabel) || other.dateLabel == dateLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_workoutExercise),dayLabel,dateLabel);
}

@override
String toString() {
    return 'WorkoutPlanProgramDto(id: $id, workoutExercise: $workoutExercise, dayLabel: $dayLabel, dateLabel: $dateLabel)';
}


}

/// @nodoc
abstract mixin class _$WorkoutPlanProgramDtoCopyWith<$Res> implements $WorkoutPlanProgramDtoCopyWith<$Res> {
  factory _$WorkoutPlanProgramDtoCopyWith(_WorkoutPlanProgramDto value, $Res Function(_WorkoutPlanProgramDto) _then) = __$WorkoutPlanProgramDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '_id') String id,@JsonKey(name: 'rounds') List<WorkoutExerciseDto> workoutExercise, String? dayLabel,@JsonKey(name: 'dayDate') String? dateLabel
});




}
/// @nodoc
class __$WorkoutPlanProgramDtoCopyWithImpl<$Res>
    implements _$WorkoutPlanProgramDtoCopyWith<$Res> {
  __$WorkoutPlanProgramDtoCopyWithImpl(this._self, this._then);

  final _WorkoutPlanProgramDto _self;
  final $Res Function(_WorkoutPlanProgramDto) _then;

/// Create a copy of WorkoutPlanProgramDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? workoutExercise = null,Object? dayLabel = freezed,Object? dateLabel = freezed,}) {
  return _then(_WorkoutPlanProgramDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,workoutExercise: null == workoutExercise ? _self._workoutExercise : workoutExercise // ignore: cast_nullable_to_non_nullable
as List<WorkoutExerciseDto>,dayLabel: freezed == dayLabel ? _self.dayLabel : dayLabel // ignore: cast_nullable_to_non_nullable
as String?,dateLabel: freezed == dateLabel ? _self.dateLabel : dateLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WorkoutExerciseDto {

@JsonKey(name: '_id') String get id; String get title; int? get duration; int? get set; String? get animation; String? get youtubeLink; String get workoutExerciseType; int? get reps; int? get restBetweenSet; String get instruction;@JsonKey(defaultValue: []) List<String> get commonMistakesToAvoid;@JsonKey(defaultValue: []) List<String> get breathingTips;@JsonKey(defaultValue: []) List<Map<String, dynamic>> get focusArea; String? get status;@JsonKey(readValue: WorkoutExerciseDto._readImage) String? get image;
/// Create a copy of WorkoutExerciseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkoutExerciseDtoCopyWith<WorkoutExerciseDto> get copyWith => _$WorkoutExerciseDtoCopyWithImpl<WorkoutExerciseDto>(this as WorkoutExerciseDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WorkoutExerciseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkoutExerciseDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.set, _this.set) || other.set == _this.set)&&(identical(other.animation, _this.animation) || other.animation == _this.animation)&&(identical(other.youtubeLink, _this.youtubeLink) || other.youtubeLink == _this.youtubeLink)&&(identical(other.workoutExerciseType, _this.workoutExerciseType) || other.workoutExerciseType == _this.workoutExerciseType)&&(identical(other.reps, _this.reps) || other.reps == _this.reps)&&(identical(other.restBetweenSet, _this.restBetweenSet) || other.restBetweenSet == _this.restBetweenSet)&&(identical(other.instruction, _this.instruction) || other.instruction == _this.instruction)&&const DeepCollectionEquality().equals(other.commonMistakesToAvoid, _this.commonMistakesToAvoid)&&const DeepCollectionEquality().equals(other.breathingTips, _this.breathingTips)&&const DeepCollectionEquality().equals(other.focusArea, _this.focusArea)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.image, _this.image) || other.image == _this.image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorkoutExerciseDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.duration,_this.set,_this.animation,_this.youtubeLink,_this.workoutExerciseType,_this.reps,_this.restBetweenSet,_this.instruction,const DeepCollectionEquality().hash(_this.commonMistakesToAvoid),const DeepCollectionEquality().hash(_this.breathingTips),const DeepCollectionEquality().hash(_this.focusArea),_this.status,_this.image);
}

@override
String toString() {
  final _this = this as WorkoutExerciseDto;
  return 'WorkoutExerciseDto(id: ${_this.id}, title: ${_this.title}, duration: ${_this.duration}, set: ${_this.set}, animation: ${_this.animation}, youtubeLink: ${_this.youtubeLink}, workoutExerciseType: ${_this.workoutExerciseType}, reps: ${_this.reps}, restBetweenSet: ${_this.restBetweenSet}, instruction: ${_this.instruction}, commonMistakesToAvoid: ${_this.commonMistakesToAvoid}, breathingTips: ${_this.breathingTips}, focusArea: ${_this.focusArea}, status: ${_this.status}, image: ${_this.image})';
}


}

/// @nodoc
abstract mixin class $WorkoutExerciseDtoCopyWith<$Res>  {
  factory $WorkoutExerciseDtoCopyWith(WorkoutExerciseDto value, $Res Function(WorkoutExerciseDto) _then) = _$WorkoutExerciseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '_id') String id, String title, int? duration, int? set, String? animation, String? youtubeLink, String workoutExerciseType, int? reps, int? restBetweenSet, String instruction,@JsonKey(defaultValue: []) List<String> commonMistakesToAvoid,@JsonKey(defaultValue: []) List<String> breathingTips,@JsonKey(defaultValue: []) List<Map<String, dynamic>> focusArea, String? status,@JsonKey(readValue: WorkoutExerciseDto._readImage) String? image
});




}
/// @nodoc
class _$WorkoutExerciseDtoCopyWithImpl<$Res>
    implements $WorkoutExerciseDtoCopyWith<$Res> {
  _$WorkoutExerciseDtoCopyWithImpl(this._self, this._then);

  final WorkoutExerciseDto _self;
  final $Res Function(WorkoutExerciseDto) _then;

/// Create a copy of WorkoutExerciseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? duration = freezed,Object? set = freezed,Object? animation = freezed,Object? youtubeLink = freezed,Object? workoutExerciseType = null,Object? reps = freezed,Object? restBetweenSet = freezed,Object? instruction = null,Object? commonMistakesToAvoid = null,Object? breathingTips = null,Object? focusArea = null,Object? status = freezed,Object? image = freezed,}) {
  return _then(WorkoutExerciseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int?,set: freezed == set ? _self.set : set // ignore: cast_nullable_to_non_nullable
as int?,animation: freezed == animation ? _self.animation : animation // ignore: cast_nullable_to_non_nullable
as String?,youtubeLink: freezed == youtubeLink ? _self.youtubeLink : youtubeLink // ignore: cast_nullable_to_non_nullable
as String?,workoutExerciseType: null == workoutExerciseType ? _self.workoutExerciseType : workoutExerciseType // ignore: cast_nullable_to_non_nullable
as String,reps: freezed == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int?,restBetweenSet: freezed == restBetweenSet ? _self.restBetweenSet : restBetweenSet // ignore: cast_nullable_to_non_nullable
as int?,instruction: null == instruction ? _self.instruction : instruction // ignore: cast_nullable_to_non_nullable
as String,commonMistakesToAvoid: null == commonMistakesToAvoid ? _self.commonMistakesToAvoid : commonMistakesToAvoid // ignore: cast_nullable_to_non_nullable
as List<String>,breathingTips: null == breathingTips ? _self.breathingTips : breathingTips // ignore: cast_nullable_to_non_nullable
as List<String>,focusArea: null == focusArea ? _self.focusArea : focusArea // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkoutExerciseDto].
extension WorkoutExerciseDtoPatterns on WorkoutExerciseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkoutExerciseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkoutExerciseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkoutExerciseDto value)  $default,){
final _that = this;
switch (_that) {
case _WorkoutExerciseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkoutExerciseDto value)?  $default,){
final _that = this;
switch (_that) {
case _WorkoutExerciseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id,  String title,  int? duration,  int? set,  String? animation,  String? youtubeLink,  String workoutExerciseType,  int? reps,  int? restBetweenSet,  String instruction, @JsonKey(defaultValue: [])  List<String> commonMistakesToAvoid, @JsonKey(defaultValue: [])  List<String> breathingTips, @JsonKey(defaultValue: [])  List<Map<String, dynamic>> focusArea,  String? status, @JsonKey(readValue: WorkoutExerciseDto._readImage)  String? image)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkoutExerciseDto() when $default != null:
return $default(_that.id,_that.title,_that.duration,_that.set,_that.animation,_that.youtubeLink,_that.workoutExerciseType,_that.reps,_that.restBetweenSet,_that.instruction,_that.commonMistakesToAvoid,_that.breathingTips,_that.focusArea,_that.status,_that.image);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id,  String title,  int? duration,  int? set,  String? animation,  String? youtubeLink,  String workoutExerciseType,  int? reps,  int? restBetweenSet,  String instruction, @JsonKey(defaultValue: [])  List<String> commonMistakesToAvoid, @JsonKey(defaultValue: [])  List<String> breathingTips, @JsonKey(defaultValue: [])  List<Map<String, dynamic>> focusArea,  String? status, @JsonKey(readValue: WorkoutExerciseDto._readImage)  String? image)  $default,) {final _that = this;
switch (_that) {
case _WorkoutExerciseDto():
return $default(_that.id,_that.title,_that.duration,_that.set,_that.animation,_that.youtubeLink,_that.workoutExerciseType,_that.reps,_that.restBetweenSet,_that.instruction,_that.commonMistakesToAvoid,_that.breathingTips,_that.focusArea,_that.status,_that.image);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '_id')  String id,  String title,  int? duration,  int? set,  String? animation,  String? youtubeLink,  String workoutExerciseType,  int? reps,  int? restBetweenSet,  String instruction, @JsonKey(defaultValue: [])  List<String> commonMistakesToAvoid, @JsonKey(defaultValue: [])  List<String> breathingTips, @JsonKey(defaultValue: [])  List<Map<String, dynamic>> focusArea,  String? status, @JsonKey(readValue: WorkoutExerciseDto._readImage)  String? image)?  $default,) {final _that = this;
switch (_that) {
case _WorkoutExerciseDto() when $default != null:
return $default(_that.id,_that.title,_that.duration,_that.set,_that.animation,_that.youtubeLink,_that.workoutExerciseType,_that.reps,_that.restBetweenSet,_that.instruction,_that.commonMistakesToAvoid,_that.breathingTips,_that.focusArea,_that.status,_that.image);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _WorkoutExerciseDto extends WorkoutExerciseDto {
  const _WorkoutExerciseDto({@JsonKey(name: '_id') required this.id, required this.title, required this.duration, required this.set, required this.animation, required this.youtubeLink, required this.workoutExerciseType, required this.reps, required this.restBetweenSet, required this.instruction, @JsonKey(defaultValue: []) required  List<String> commonMistakesToAvoid, @JsonKey(defaultValue: []) required  List<String> breathingTips, @JsonKey(defaultValue: []) required  List<Map<String, dynamic>> focusArea, required this.status, @JsonKey(readValue: WorkoutExerciseDto._readImage) required this.image}): _commonMistakesToAvoid = commonMistakesToAvoid,_breathingTips = breathingTips,_focusArea = focusArea,super._();
  factory _WorkoutExerciseDto.fromJson(Map<String, dynamic> json) => _$WorkoutExerciseDtoFromJson(json);

@override@JsonKey(name: '_id') final  String id;
@override final  String title;
@override final  int? duration;
@override final  int? set;
@override final  String? animation;
@override final  String? youtubeLink;
@override final  String workoutExerciseType;
@override final  int? reps;
@override final  int? restBetweenSet;
@override final  String instruction;
 final  List<String> _commonMistakesToAvoid;
@override@JsonKey(defaultValue: []) List<String> get commonMistakesToAvoid {
  if (_commonMistakesToAvoid is EqualUnmodifiableListView) return _commonMistakesToAvoid;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_commonMistakesToAvoid);
}

 final  List<String> _breathingTips;
@override@JsonKey(defaultValue: []) List<String> get breathingTips {
  if (_breathingTips is EqualUnmodifiableListView) return _breathingTips;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_breathingTips);
}

 final  List<Map<String, dynamic>> _focusArea;
@override@JsonKey(defaultValue: []) List<Map<String, dynamic>> get focusArea {
  if (_focusArea is EqualUnmodifiableListView) return _focusArea;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_focusArea);
}

@override final  String? status;
@override@JsonKey(readValue: WorkoutExerciseDto._readImage) final  String? image;

/// Create a copy of WorkoutExerciseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkoutExerciseDtoCopyWith<_WorkoutExerciseDto> get copyWith => __$WorkoutExerciseDtoCopyWithImpl<_WorkoutExerciseDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkoutExerciseDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.set, set) || other.set == set)&&(identical(other.animation, animation) || other.animation == animation)&&(identical(other.youtubeLink, youtubeLink) || other.youtubeLink == youtubeLink)&&(identical(other.workoutExerciseType, workoutExerciseType) || other.workoutExerciseType == workoutExerciseType)&&(identical(other.reps, reps) || other.reps == reps)&&(identical(other.restBetweenSet, restBetweenSet) || other.restBetweenSet == restBetweenSet)&&(identical(other.instruction, instruction) || other.instruction == instruction)&&const DeepCollectionEquality().equals(other.commonMistakesToAvoid, _commonMistakesToAvoid)&&const DeepCollectionEquality().equals(other.breathingTips, _breathingTips)&&const DeepCollectionEquality().equals(other.focusArea, _focusArea)&&(identical(other.status, status) || other.status == status)&&(identical(other.image, image) || other.image == image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,duration,set,animation,youtubeLink,workoutExerciseType,reps,restBetweenSet,instruction,const DeepCollectionEquality().hash(_commonMistakesToAvoid),const DeepCollectionEquality().hash(_breathingTips),const DeepCollectionEquality().hash(_focusArea),status,image);
}

@override
String toString() {
    return 'WorkoutExerciseDto(id: $id, title: $title, duration: $duration, set: $set, animation: $animation, youtubeLink: $youtubeLink, workoutExerciseType: $workoutExerciseType, reps: $reps, restBetweenSet: $restBetweenSet, instruction: $instruction, commonMistakesToAvoid: $commonMistakesToAvoid, breathingTips: $breathingTips, focusArea: $focusArea, status: $status, image: $image)';
}


}

/// @nodoc
abstract mixin class _$WorkoutExerciseDtoCopyWith<$Res> implements $WorkoutExerciseDtoCopyWith<$Res> {
  factory _$WorkoutExerciseDtoCopyWith(_WorkoutExerciseDto value, $Res Function(_WorkoutExerciseDto) _then) = __$WorkoutExerciseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '_id') String id, String title, int? duration, int? set, String? animation, String? youtubeLink, String workoutExerciseType, int? reps, int? restBetweenSet, String instruction,@JsonKey(defaultValue: []) List<String> commonMistakesToAvoid,@JsonKey(defaultValue: []) List<String> breathingTips,@JsonKey(defaultValue: []) List<Map<String, dynamic>> focusArea, String? status,@JsonKey(readValue: WorkoutExerciseDto._readImage) String? image
});




}
/// @nodoc
class __$WorkoutExerciseDtoCopyWithImpl<$Res>
    implements _$WorkoutExerciseDtoCopyWith<$Res> {
  __$WorkoutExerciseDtoCopyWithImpl(this._self, this._then);

  final _WorkoutExerciseDto _self;
  final $Res Function(_WorkoutExerciseDto) _then;

/// Create a copy of WorkoutExerciseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? duration = freezed,Object? set = freezed,Object? animation = freezed,Object? youtubeLink = freezed,Object? workoutExerciseType = null,Object? reps = freezed,Object? restBetweenSet = freezed,Object? instruction = null,Object? commonMistakesToAvoid = null,Object? breathingTips = null,Object? focusArea = null,Object? status = freezed,Object? image = freezed,}) {
  return _then(_WorkoutExerciseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int?,set: freezed == set ? _self.set : set // ignore: cast_nullable_to_non_nullable
as int?,animation: freezed == animation ? _self.animation : animation // ignore: cast_nullable_to_non_nullable
as String?,youtubeLink: freezed == youtubeLink ? _self.youtubeLink : youtubeLink // ignore: cast_nullable_to_non_nullable
as String?,workoutExerciseType: null == workoutExerciseType ? _self.workoutExerciseType : workoutExerciseType // ignore: cast_nullable_to_non_nullable
as String,reps: freezed == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int?,restBetweenSet: freezed == restBetweenSet ? _self.restBetweenSet : restBetweenSet // ignore: cast_nullable_to_non_nullable
as int?,instruction: null == instruction ? _self.instruction : instruction // ignore: cast_nullable_to_non_nullable
as String,commonMistakesToAvoid: null == commonMistakesToAvoid ? _self._commonMistakesToAvoid : commonMistakesToAvoid // ignore: cast_nullable_to_non_nullable
as List<String>,breathingTips: null == breathingTips ? _self._breathingTips : breathingTips // ignore: cast_nullable_to_non_nullable
as List<String>,focusArea: null == focusArea ? _self._focusArea : focusArea // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
