// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workout_exercise_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WorkoutExerciseEntity {

 String get id; String get name; WorkoutExerciseType get type; String? get animation; String? get ytLink; int? get durationInSecs; int? get reps; String get instruction; List<WorkoutExerciseFocusArea> get focusArea; List<String> get mistakesToAvoid; List<String> get breathingTips; String get status; int? get restBetweenSet; int? get set; String? get image; bool get isCompleted;
/// Create a copy of WorkoutExerciseEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkoutExerciseEntityCopyWith<WorkoutExerciseEntity> get copyWith => _$WorkoutExerciseEntityCopyWithImpl<WorkoutExerciseEntity>(this as WorkoutExerciseEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WorkoutExerciseEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkoutExerciseEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.animation, _this.animation) || other.animation == _this.animation)&&(identical(other.ytLink, _this.ytLink) || other.ytLink == _this.ytLink)&&(identical(other.durationInSecs, _this.durationInSecs) || other.durationInSecs == _this.durationInSecs)&&(identical(other.reps, _this.reps) || other.reps == _this.reps)&&(identical(other.instruction, _this.instruction) || other.instruction == _this.instruction)&&const DeepCollectionEquality().equals(other.focusArea, _this.focusArea)&&const DeepCollectionEquality().equals(other.mistakesToAvoid, _this.mistakesToAvoid)&&const DeepCollectionEquality().equals(other.breathingTips, _this.breathingTips)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.restBetweenSet, _this.restBetweenSet) || other.restBetweenSet == _this.restBetweenSet)&&(identical(other.set, _this.set) || other.set == _this.set)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.isCompleted, _this.isCompleted) || other.isCompleted == _this.isCompleted));
}


@override
int get hashCode {
  final _this = this as WorkoutExerciseEntity;
  return Object.hash(runtimeType,_this.id,_this.name,_this.type,_this.animation,_this.ytLink,_this.durationInSecs,_this.reps,_this.instruction,const DeepCollectionEquality().hash(_this.focusArea),const DeepCollectionEquality().hash(_this.mistakesToAvoid),const DeepCollectionEquality().hash(_this.breathingTips),_this.status,_this.restBetweenSet,_this.set,_this.image,_this.isCompleted);
}

@override
String toString() {
  final _this = this as WorkoutExerciseEntity;
  return 'WorkoutExerciseEntity(id: ${_this.id}, name: ${_this.name}, type: ${_this.type}, animation: ${_this.animation}, ytLink: ${_this.ytLink}, durationInSecs: ${_this.durationInSecs}, reps: ${_this.reps}, instruction: ${_this.instruction}, focusArea: ${_this.focusArea}, mistakesToAvoid: ${_this.mistakesToAvoid}, breathingTips: ${_this.breathingTips}, status: ${_this.status}, restBetweenSet: ${_this.restBetweenSet}, set: ${_this.set}, image: ${_this.image}, isCompleted: ${_this.isCompleted})';
}


}

/// @nodoc
abstract mixin class $WorkoutExerciseEntityCopyWith<$Res>  {
  factory $WorkoutExerciseEntityCopyWith(WorkoutExerciseEntity value, $Res Function(WorkoutExerciseEntity) _then) = _$WorkoutExerciseEntityCopyWithImpl;
@useResult
$Res call({
 String id, String name, WorkoutExerciseType type, String? animation, String? ytLink, int? durationInSecs, int? reps, String instruction, List<WorkoutExerciseFocusArea> focusArea, List<String> mistakesToAvoid, List<String> breathingTips, String status, int? restBetweenSet, int? set, String? image, bool isCompleted
});




}
/// @nodoc
class _$WorkoutExerciseEntityCopyWithImpl<$Res>
    implements $WorkoutExerciseEntityCopyWith<$Res> {
  _$WorkoutExerciseEntityCopyWithImpl(this._self, this._then);

  final WorkoutExerciseEntity _self;
  final $Res Function(WorkoutExerciseEntity) _then;

/// Create a copy of WorkoutExerciseEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? type = null,Object? animation = freezed,Object? ytLink = freezed,Object? durationInSecs = freezed,Object? reps = freezed,Object? instruction = null,Object? focusArea = null,Object? mistakesToAvoid = null,Object? breathingTips = null,Object? status = null,Object? restBetweenSet = freezed,Object? set = freezed,Object? image = freezed,Object? isCompleted = null,}) {
  return _then(WorkoutExerciseEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as WorkoutExerciseType,animation: freezed == animation ? _self.animation : animation // ignore: cast_nullable_to_non_nullable
as String?,ytLink: freezed == ytLink ? _self.ytLink : ytLink // ignore: cast_nullable_to_non_nullable
as String?,durationInSecs: freezed == durationInSecs ? _self.durationInSecs : durationInSecs // ignore: cast_nullable_to_non_nullable
as int?,reps: freezed == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int?,instruction: null == instruction ? _self.instruction : instruction // ignore: cast_nullable_to_non_nullable
as String,focusArea: null == focusArea ? _self.focusArea : focusArea // ignore: cast_nullable_to_non_nullable
as List<WorkoutExerciseFocusArea>,mistakesToAvoid: null == mistakesToAvoid ? _self.mistakesToAvoid : mistakesToAvoid // ignore: cast_nullable_to_non_nullable
as List<String>,breathingTips: null == breathingTips ? _self.breathingTips : breathingTips // ignore: cast_nullable_to_non_nullable
as List<String>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,restBetweenSet: freezed == restBetweenSet ? _self.restBetweenSet : restBetweenSet // ignore: cast_nullable_to_non_nullable
as int?,set: freezed == set ? _self.set : set // ignore: cast_nullable_to_non_nullable
as int?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkoutExerciseEntity].
extension WorkoutExerciseEntityPatterns on WorkoutExerciseEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkoutExerciseEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkoutExerciseEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkoutExerciseEntity value)  $default,){
final _that = this;
switch (_that) {
case _WorkoutExerciseEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkoutExerciseEntity value)?  $default,){
final _that = this;
switch (_that) {
case _WorkoutExerciseEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  WorkoutExerciseType type,  String? animation,  String? ytLink,  int? durationInSecs,  int? reps,  String instruction,  List<WorkoutExerciseFocusArea> focusArea,  List<String> mistakesToAvoid,  List<String> breathingTips,  String status,  int? restBetweenSet,  int? set,  String? image,  bool isCompleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkoutExerciseEntity() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.animation,_that.ytLink,_that.durationInSecs,_that.reps,_that.instruction,_that.focusArea,_that.mistakesToAvoid,_that.breathingTips,_that.status,_that.restBetweenSet,_that.set,_that.image,_that.isCompleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  WorkoutExerciseType type,  String? animation,  String? ytLink,  int? durationInSecs,  int? reps,  String instruction,  List<WorkoutExerciseFocusArea> focusArea,  List<String> mistakesToAvoid,  List<String> breathingTips,  String status,  int? restBetweenSet,  int? set,  String? image,  bool isCompleted)  $default,) {final _that = this;
switch (_that) {
case _WorkoutExerciseEntity():
return $default(_that.id,_that.name,_that.type,_that.animation,_that.ytLink,_that.durationInSecs,_that.reps,_that.instruction,_that.focusArea,_that.mistakesToAvoid,_that.breathingTips,_that.status,_that.restBetweenSet,_that.set,_that.image,_that.isCompleted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  WorkoutExerciseType type,  String? animation,  String? ytLink,  int? durationInSecs,  int? reps,  String instruction,  List<WorkoutExerciseFocusArea> focusArea,  List<String> mistakesToAvoid,  List<String> breathingTips,  String status,  int? restBetweenSet,  int? set,  String? image,  bool isCompleted)?  $default,) {final _that = this;
switch (_that) {
case _WorkoutExerciseEntity() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.animation,_that.ytLink,_that.durationInSecs,_that.reps,_that.instruction,_that.focusArea,_that.mistakesToAvoid,_that.breathingTips,_that.status,_that.restBetweenSet,_that.set,_that.image,_that.isCompleted);case _:
  return null;

}
}

}

/// @nodoc


class _WorkoutExerciseEntity implements WorkoutExerciseEntity {
  const _WorkoutExerciseEntity({required this.id, required this.name, required this.type, this.animation, this.ytLink, this.durationInSecs, this.reps, required this.instruction, required  List<WorkoutExerciseFocusArea> focusArea, required  List<String> mistakesToAvoid, required  List<String> breathingTips, required this.status, this.restBetweenSet, this.set, this.image, required this.isCompleted}): _focusArea = focusArea,_mistakesToAvoid = mistakesToAvoid,_breathingTips = breathingTips;
  

@override final  String id;
@override final  String name;
@override final  WorkoutExerciseType type;
@override final  String? animation;
@override final  String? ytLink;
@override final  int? durationInSecs;
@override final  int? reps;
@override final  String instruction;
 final  List<WorkoutExerciseFocusArea> _focusArea;
@override List<WorkoutExerciseFocusArea> get focusArea {
  if (_focusArea is EqualUnmodifiableListView) return _focusArea;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_focusArea);
}

 final  List<String> _mistakesToAvoid;
@override List<String> get mistakesToAvoid {
  if (_mistakesToAvoid is EqualUnmodifiableListView) return _mistakesToAvoid;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mistakesToAvoid);
}

 final  List<String> _breathingTips;
@override List<String> get breathingTips {
  if (_breathingTips is EqualUnmodifiableListView) return _breathingTips;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_breathingTips);
}

@override final  String status;
@override final  int? restBetweenSet;
@override final  int? set;
@override final  String? image;
@override final  bool isCompleted;

/// Create a copy of WorkoutExerciseEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkoutExerciseEntityCopyWith<_WorkoutExerciseEntity> get copyWith => __$WorkoutExerciseEntityCopyWithImpl<_WorkoutExerciseEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkoutExerciseEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.animation, animation) || other.animation == animation)&&(identical(other.ytLink, ytLink) || other.ytLink == ytLink)&&(identical(other.durationInSecs, durationInSecs) || other.durationInSecs == durationInSecs)&&(identical(other.reps, reps) || other.reps == reps)&&(identical(other.instruction, instruction) || other.instruction == instruction)&&const DeepCollectionEquality().equals(other.focusArea, _focusArea)&&const DeepCollectionEquality().equals(other.mistakesToAvoid, _mistakesToAvoid)&&const DeepCollectionEquality().equals(other.breathingTips, _breathingTips)&&(identical(other.status, status) || other.status == status)&&(identical(other.restBetweenSet, restBetweenSet) || other.restBetweenSet == restBetweenSet)&&(identical(other.set, set) || other.set == set)&&(identical(other.image, image) || other.image == image)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,type,animation,ytLink,durationInSecs,reps,instruction,const DeepCollectionEquality().hash(_focusArea),const DeepCollectionEquality().hash(_mistakesToAvoid),const DeepCollectionEquality().hash(_breathingTips),status,restBetweenSet,set,image,isCompleted);
}

@override
String toString() {
    return 'WorkoutExerciseEntity(id: $id, name: $name, type: $type, animation: $animation, ytLink: $ytLink, durationInSecs: $durationInSecs, reps: $reps, instruction: $instruction, focusArea: $focusArea, mistakesToAvoid: $mistakesToAvoid, breathingTips: $breathingTips, status: $status, restBetweenSet: $restBetweenSet, set: $set, image: $image, isCompleted: $isCompleted)';
}


}

/// @nodoc
abstract mixin class _$WorkoutExerciseEntityCopyWith<$Res> implements $WorkoutExerciseEntityCopyWith<$Res> {
  factory _$WorkoutExerciseEntityCopyWith(_WorkoutExerciseEntity value, $Res Function(_WorkoutExerciseEntity) _then) = __$WorkoutExerciseEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, WorkoutExerciseType type, String? animation, String? ytLink, int? durationInSecs, int? reps, String instruction, List<WorkoutExerciseFocusArea> focusArea, List<String> mistakesToAvoid, List<String> breathingTips, String status, int? restBetweenSet, int? set, String? image, bool isCompleted
});




}
/// @nodoc
class __$WorkoutExerciseEntityCopyWithImpl<$Res>
    implements _$WorkoutExerciseEntityCopyWith<$Res> {
  __$WorkoutExerciseEntityCopyWithImpl(this._self, this._then);

  final _WorkoutExerciseEntity _self;
  final $Res Function(_WorkoutExerciseEntity) _then;

/// Create a copy of WorkoutExerciseEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? type = null,Object? animation = freezed,Object? ytLink = freezed,Object? durationInSecs = freezed,Object? reps = freezed,Object? instruction = null,Object? focusArea = null,Object? mistakesToAvoid = null,Object? breathingTips = null,Object? status = null,Object? restBetweenSet = freezed,Object? set = freezed,Object? image = freezed,Object? isCompleted = null,}) {
  return _then(_WorkoutExerciseEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as WorkoutExerciseType,animation: freezed == animation ? _self.animation : animation // ignore: cast_nullable_to_non_nullable
as String?,ytLink: freezed == ytLink ? _self.ytLink : ytLink // ignore: cast_nullable_to_non_nullable
as String?,durationInSecs: freezed == durationInSecs ? _self.durationInSecs : durationInSecs // ignore: cast_nullable_to_non_nullable
as int?,reps: freezed == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int?,instruction: null == instruction ? _self.instruction : instruction // ignore: cast_nullable_to_non_nullable
as String,focusArea: null == focusArea ? _self._focusArea : focusArea // ignore: cast_nullable_to_non_nullable
as List<WorkoutExerciseFocusArea>,mistakesToAvoid: null == mistakesToAvoid ? _self._mistakesToAvoid : mistakesToAvoid // ignore: cast_nullable_to_non_nullable
as List<String>,breathingTips: null == breathingTips ? _self._breathingTips : breathingTips // ignore: cast_nullable_to_non_nullable
as List<String>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,restBetweenSet: freezed == restBetweenSet ? _self.restBetweenSet : restBetweenSet // ignore: cast_nullable_to_non_nullable
as int?,set: freezed == set ? _self.set : set // ignore: cast_nullable_to_non_nullable
as int?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
