// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coach_plan_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CoachExerciseDraft {

 Object? get localId; String get title; String get type; int? get durationSeconds; int? get sets; int? get reps; int get restSeconds; String get instruction; String? get youtubeLink;
/// Create a copy of CoachExerciseDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoachExerciseDraftCopyWith<CoachExerciseDraft> get copyWith => _$CoachExerciseDraftCopyWithImpl<CoachExerciseDraft>(this as CoachExerciseDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CoachExerciseDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoachExerciseDraft&&const DeepCollectionEquality().equals(other.localId, _this.localId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.sets, _this.sets) || other.sets == _this.sets)&&(identical(other.reps, _this.reps) || other.reps == _this.reps)&&(identical(other.restSeconds, _this.restSeconds) || other.restSeconds == _this.restSeconds)&&(identical(other.instruction, _this.instruction) || other.instruction == _this.instruction)&&(identical(other.youtubeLink, _this.youtubeLink) || other.youtubeLink == _this.youtubeLink));
}


@override
int get hashCode {
  final _this = this as CoachExerciseDraft;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.localId),_this.title,_this.type,_this.durationSeconds,_this.sets,_this.reps,_this.restSeconds,_this.instruction,_this.youtubeLink);
}

@override
String toString() {
  final _this = this as CoachExerciseDraft;
  return 'CoachExerciseDraft(localId: ${_this.localId}, title: ${_this.title}, type: ${_this.type}, durationSeconds: ${_this.durationSeconds}, sets: ${_this.sets}, reps: ${_this.reps}, restSeconds: ${_this.restSeconds}, instruction: ${_this.instruction}, youtubeLink: ${_this.youtubeLink})';
}


}

/// @nodoc
abstract mixin class $CoachExerciseDraftCopyWith<$Res>  {
  factory $CoachExerciseDraftCopyWith(CoachExerciseDraft value, $Res Function(CoachExerciseDraft) _then) = _$CoachExerciseDraftCopyWithImpl;
@useResult
$Res call({
 Object? localId, String title, String type, int? durationSeconds, int? sets, int? reps, int restSeconds, String instruction, String? youtubeLink
});




}
/// @nodoc
class _$CoachExerciseDraftCopyWithImpl<$Res>
    implements $CoachExerciseDraftCopyWith<$Res> {
  _$CoachExerciseDraftCopyWithImpl(this._self, this._then);

  final CoachExerciseDraft _self;
  final $Res Function(CoachExerciseDraft) _then;

/// Create a copy of CoachExerciseDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? localId = freezed,Object? title = null,Object? type = null,Object? durationSeconds = freezed,Object? sets = freezed,Object? reps = freezed,Object? restSeconds = null,Object? instruction = null,Object? youtubeLink = freezed,}) {
  return _then(CoachExerciseDraft(
localId: freezed == localId ? _self.localId : localId ,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,sets: freezed == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as int?,reps: freezed == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int?,restSeconds: null == restSeconds ? _self.restSeconds : restSeconds // ignore: cast_nullable_to_non_nullable
as int,instruction: null == instruction ? _self.instruction : instruction // ignore: cast_nullable_to_non_nullable
as String,youtubeLink: freezed == youtubeLink ? _self.youtubeLink : youtubeLink // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CoachExerciseDraft].
extension CoachExerciseDraftPatterns on CoachExerciseDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoachExerciseDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoachExerciseDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoachExerciseDraft value)  $default,){
final _that = this;
switch (_that) {
case _CoachExerciseDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoachExerciseDraft value)?  $default,){
final _that = this;
switch (_that) {
case _CoachExerciseDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Object? localId,  String title,  String type,  int? durationSeconds,  int? sets,  int? reps,  int restSeconds,  String instruction,  String? youtubeLink)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoachExerciseDraft() when $default != null:
return $default(_that.localId,_that.title,_that.type,_that.durationSeconds,_that.sets,_that.reps,_that.restSeconds,_that.instruction,_that.youtubeLink);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Object? localId,  String title,  String type,  int? durationSeconds,  int? sets,  int? reps,  int restSeconds,  String instruction,  String? youtubeLink)  $default,) {final _that = this;
switch (_that) {
case _CoachExerciseDraft():
return $default(_that.localId,_that.title,_that.type,_that.durationSeconds,_that.sets,_that.reps,_that.restSeconds,_that.instruction,_that.youtubeLink);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Object? localId,  String title,  String type,  int? durationSeconds,  int? sets,  int? reps,  int restSeconds,  String instruction,  String? youtubeLink)?  $default,) {final _that = this;
switch (_that) {
case _CoachExerciseDraft() when $default != null:
return $default(_that.localId,_that.title,_that.type,_that.durationSeconds,_that.sets,_that.reps,_that.restSeconds,_that.instruction,_that.youtubeLink);case _:
  return null;

}
}

}

/// @nodoc


class _CoachExerciseDraft extends CoachExerciseDraft {
  const _CoachExerciseDraft({this.localId, this.title = '', this.type = 'set-reps', this.durationSeconds, this.sets = 3, this.reps = 10, this.restSeconds = 30, this.instruction = '', this.youtubeLink}): super._();
  

@override final  Object? localId;
@override@JsonKey() final  String title;
@override@JsonKey() final  String type;
@override final  int? durationSeconds;
@override@JsonKey() final  int? sets;
@override@JsonKey() final  int? reps;
@override@JsonKey() final  int restSeconds;
@override@JsonKey() final  String instruction;
@override final  String? youtubeLink;

/// Create a copy of CoachExerciseDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoachExerciseDraftCopyWith<_CoachExerciseDraft> get copyWith => __$CoachExerciseDraftCopyWithImpl<_CoachExerciseDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachExerciseDraft&&const DeepCollectionEquality().equals(other.localId, localId)&&(identical(other.title, title) || other.title == title)&&(identical(other.type, type) || other.type == type)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.sets, sets) || other.sets == sets)&&(identical(other.reps, reps) || other.reps == reps)&&(identical(other.restSeconds, restSeconds) || other.restSeconds == restSeconds)&&(identical(other.instruction, instruction) || other.instruction == instruction)&&(identical(other.youtubeLink, youtubeLink) || other.youtubeLink == youtubeLink));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(localId),title,type,durationSeconds,sets,reps,restSeconds,instruction,youtubeLink);
}

@override
String toString() {
    return 'CoachExerciseDraft(localId: $localId, title: $title, type: $type, durationSeconds: $durationSeconds, sets: $sets, reps: $reps, restSeconds: $restSeconds, instruction: $instruction, youtubeLink: $youtubeLink)';
}


}

/// @nodoc
abstract mixin class _$CoachExerciseDraftCopyWith<$Res> implements $CoachExerciseDraftCopyWith<$Res> {
  factory _$CoachExerciseDraftCopyWith(_CoachExerciseDraft value, $Res Function(_CoachExerciseDraft) _then) = __$CoachExerciseDraftCopyWithImpl;
@override @useResult
$Res call({
 Object? localId, String title, String type, int? durationSeconds, int? sets, int? reps, int restSeconds, String instruction, String? youtubeLink
});




}
/// @nodoc
class __$CoachExerciseDraftCopyWithImpl<$Res>
    implements _$CoachExerciseDraftCopyWith<$Res> {
  __$CoachExerciseDraftCopyWithImpl(this._self, this._then);

  final _CoachExerciseDraft _self;
  final $Res Function(_CoachExerciseDraft) _then;

/// Create a copy of CoachExerciseDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? localId = freezed,Object? title = null,Object? type = null,Object? durationSeconds = freezed,Object? sets = freezed,Object? reps = freezed,Object? restSeconds = null,Object? instruction = null,Object? youtubeLink = freezed,}) {
  return _then(_CoachExerciseDraft(
localId: freezed == localId ? _self.localId : localId ,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,sets: freezed == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as int?,reps: freezed == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int?,restSeconds: null == restSeconds ? _self.restSeconds : restSeconds // ignore: cast_nullable_to_non_nullable
as int,instruction: null == instruction ? _self.instruction : instruction // ignore: cast_nullable_to_non_nullable
as String,youtubeLink: freezed == youtubeLink ? _self.youtubeLink : youtubeLink // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$CoachDayDraft {

 Object? get localId; List<CoachExerciseDraft> get exercises;
/// Create a copy of CoachDayDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoachDayDraftCopyWith<CoachDayDraft> get copyWith => _$CoachDayDraftCopyWithImpl<CoachDayDraft>(this as CoachDayDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CoachDayDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoachDayDraft&&const DeepCollectionEquality().equals(other.localId, _this.localId)&&const DeepCollectionEquality().equals(other.exercises, _this.exercises));
}


@override
int get hashCode {
  final _this = this as CoachDayDraft;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.localId),const DeepCollectionEquality().hash(_this.exercises));
}

@override
String toString() {
  final _this = this as CoachDayDraft;
  return 'CoachDayDraft(localId: ${_this.localId}, exercises: ${_this.exercises})';
}


}

/// @nodoc
abstract mixin class $CoachDayDraftCopyWith<$Res>  {
  factory $CoachDayDraftCopyWith(CoachDayDraft value, $Res Function(CoachDayDraft) _then) = _$CoachDayDraftCopyWithImpl;
@useResult
$Res call({
 Object? localId, List<CoachExerciseDraft> exercises
});




}
/// @nodoc
class _$CoachDayDraftCopyWithImpl<$Res>
    implements $CoachDayDraftCopyWith<$Res> {
  _$CoachDayDraftCopyWithImpl(this._self, this._then);

  final CoachDayDraft _self;
  final $Res Function(CoachDayDraft) _then;

/// Create a copy of CoachDayDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? localId = freezed,Object? exercises = null,}) {
  return _then(CoachDayDraft(
localId: freezed == localId ? _self.localId : localId ,exercises: null == exercises ? _self.exercises : exercises // ignore: cast_nullable_to_non_nullable
as List<CoachExerciseDraft>,
  ));
}

}


/// Adds pattern-matching-related methods to [CoachDayDraft].
extension CoachDayDraftPatterns on CoachDayDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoachDayDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoachDayDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoachDayDraft value)  $default,){
final _that = this;
switch (_that) {
case _CoachDayDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoachDayDraft value)?  $default,){
final _that = this;
switch (_that) {
case _CoachDayDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Object? localId,  List<CoachExerciseDraft> exercises)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoachDayDraft() when $default != null:
return $default(_that.localId,_that.exercises);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Object? localId,  List<CoachExerciseDraft> exercises)  $default,) {final _that = this;
switch (_that) {
case _CoachDayDraft():
return $default(_that.localId,_that.exercises);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Object? localId,  List<CoachExerciseDraft> exercises)?  $default,) {final _that = this;
switch (_that) {
case _CoachDayDraft() when $default != null:
return $default(_that.localId,_that.exercises);case _:
  return null;

}
}

}

/// @nodoc


class _CoachDayDraft implements CoachDayDraft {
  const _CoachDayDraft({this.localId,  List<CoachExerciseDraft> exercises = const [CoachExerciseDraft()]}): _exercises = exercises;
  

@override final  Object? localId;
 final  List<CoachExerciseDraft> _exercises;
@override@JsonKey() List<CoachExerciseDraft> get exercises {
  if (_exercises is EqualUnmodifiableListView) return _exercises;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_exercises);
}


/// Create a copy of CoachDayDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoachDayDraftCopyWith<_CoachDayDraft> get copyWith => __$CoachDayDraftCopyWithImpl<_CoachDayDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachDayDraft&&const DeepCollectionEquality().equals(other.localId, localId)&&const DeepCollectionEquality().equals(other.exercises, _exercises));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(localId),const DeepCollectionEquality().hash(_exercises));
}

@override
String toString() {
    return 'CoachDayDraft(localId: $localId, exercises: $exercises)';
}


}

/// @nodoc
abstract mixin class _$CoachDayDraftCopyWith<$Res> implements $CoachDayDraftCopyWith<$Res> {
  factory _$CoachDayDraftCopyWith(_CoachDayDraft value, $Res Function(_CoachDayDraft) _then) = __$CoachDayDraftCopyWithImpl;
@override @useResult
$Res call({
 Object? localId, List<CoachExerciseDraft> exercises
});




}
/// @nodoc
class __$CoachDayDraftCopyWithImpl<$Res>
    implements _$CoachDayDraftCopyWith<$Res> {
  __$CoachDayDraftCopyWithImpl(this._self, this._then);

  final _CoachDayDraft _self;
  final $Res Function(_CoachDayDraft) _then;

/// Create a copy of CoachDayDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? localId = freezed,Object? exercises = null,}) {
  return _then(_CoachDayDraft(
localId: freezed == localId ? _self.localId : localId ,exercises: null == exercises ? _self._exercises : exercises // ignore: cast_nullable_to_non_nullable
as List<CoachExerciseDraft>,
  ));
}


}

/// @nodoc
mixin _$CoachPlanDraft {

 String? get id; String get title; String get description; String? get categoryId; String get level; int get durationMinutes; int get calories; String? get imageUrl; String? get imagePublicId; List<CoachDayDraft> get days; List<String> get assignedTo;
/// Create a copy of CoachPlanDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoachPlanDraftCopyWith<CoachPlanDraft> get copyWith => _$CoachPlanDraftCopyWithImpl<CoachPlanDraft>(this as CoachPlanDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CoachPlanDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoachPlanDraft&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes)&&(identical(other.calories, _this.calories) || other.calories == _this.calories)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.imagePublicId, _this.imagePublicId) || other.imagePublicId == _this.imagePublicId)&&const DeepCollectionEquality().equals(other.days, _this.days)&&const DeepCollectionEquality().equals(other.assignedTo, _this.assignedTo));
}


@override
int get hashCode {
  final _this = this as CoachPlanDraft;
  return Object.hash(runtimeType,_this.id,_this.title,_this.description,_this.categoryId,_this.level,_this.durationMinutes,_this.calories,_this.imageUrl,_this.imagePublicId,const DeepCollectionEquality().hash(_this.days),const DeepCollectionEquality().hash(_this.assignedTo));
}

@override
String toString() {
  final _this = this as CoachPlanDraft;
  return 'CoachPlanDraft(id: ${_this.id}, title: ${_this.title}, description: ${_this.description}, categoryId: ${_this.categoryId}, level: ${_this.level}, durationMinutes: ${_this.durationMinutes}, calories: ${_this.calories}, imageUrl: ${_this.imageUrl}, imagePublicId: ${_this.imagePublicId}, days: ${_this.days}, assignedTo: ${_this.assignedTo})';
}


}

/// @nodoc
abstract mixin class $CoachPlanDraftCopyWith<$Res>  {
  factory $CoachPlanDraftCopyWith(CoachPlanDraft value, $Res Function(CoachPlanDraft) _then) = _$CoachPlanDraftCopyWithImpl;
@useResult
$Res call({
 String? id, String title, String description, String? categoryId, String level, int durationMinutes, int calories, String? imageUrl, String? imagePublicId, List<CoachDayDraft> days, List<String> assignedTo
});




}
/// @nodoc
class _$CoachPlanDraftCopyWithImpl<$Res>
    implements $CoachPlanDraftCopyWith<$Res> {
  _$CoachPlanDraftCopyWithImpl(this._self, this._then);

  final CoachPlanDraft _self;
  final $Res Function(CoachPlanDraft) _then;

/// Create a copy of CoachPlanDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? title = null,Object? description = null,Object? categoryId = freezed,Object? level = null,Object? durationMinutes = null,Object? calories = null,Object? imageUrl = freezed,Object? imagePublicId = freezed,Object? days = null,Object? assignedTo = null,}) {
  return _then(CoachPlanDraft(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,calories: null == calories ? _self.calories : calories // ignore: cast_nullable_to_non_nullable
as int,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,imagePublicId: freezed == imagePublicId ? _self.imagePublicId : imagePublicId // ignore: cast_nullable_to_non_nullable
as String?,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<CoachDayDraft>,assignedTo: null == assignedTo ? _self.assignedTo : assignedTo // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [CoachPlanDraft].
extension CoachPlanDraftPatterns on CoachPlanDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoachPlanDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoachPlanDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoachPlanDraft value)  $default,){
final _that = this;
switch (_that) {
case _CoachPlanDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoachPlanDraft value)?  $default,){
final _that = this;
switch (_that) {
case _CoachPlanDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String title,  String description,  String? categoryId,  String level,  int durationMinutes,  int calories,  String? imageUrl,  String? imagePublicId,  List<CoachDayDraft> days,  List<String> assignedTo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoachPlanDraft() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.categoryId,_that.level,_that.durationMinutes,_that.calories,_that.imageUrl,_that.imagePublicId,_that.days,_that.assignedTo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String title,  String description,  String? categoryId,  String level,  int durationMinutes,  int calories,  String? imageUrl,  String? imagePublicId,  List<CoachDayDraft> days,  List<String> assignedTo)  $default,) {final _that = this;
switch (_that) {
case _CoachPlanDraft():
return $default(_that.id,_that.title,_that.description,_that.categoryId,_that.level,_that.durationMinutes,_that.calories,_that.imageUrl,_that.imagePublicId,_that.days,_that.assignedTo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String title,  String description,  String? categoryId,  String level,  int durationMinutes,  int calories,  String? imageUrl,  String? imagePublicId,  List<CoachDayDraft> days,  List<String> assignedTo)?  $default,) {final _that = this;
switch (_that) {
case _CoachPlanDraft() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.categoryId,_that.level,_that.durationMinutes,_that.calories,_that.imageUrl,_that.imagePublicId,_that.days,_that.assignedTo);case _:
  return null;

}
}

}

/// @nodoc


class _CoachPlanDraft extends CoachPlanDraft {
  const _CoachPlanDraft({this.id, this.title = '', this.description = '', this.categoryId, this.level = 'beginner', this.durationMinutes = 30, this.calories = 200, this.imageUrl, this.imagePublicId,  List<CoachDayDraft> days = const [CoachDayDraft()],  List<String> assignedTo = const []}): _days = days,_assignedTo = assignedTo,super._();
  

@override final  String? id;
@override@JsonKey() final  String title;
@override@JsonKey() final  String description;
@override final  String? categoryId;
@override@JsonKey() final  String level;
@override@JsonKey() final  int durationMinutes;
@override@JsonKey() final  int calories;
@override final  String? imageUrl;
@override final  String? imagePublicId;
 final  List<CoachDayDraft> _days;
@override@JsonKey() List<CoachDayDraft> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

 final  List<String> _assignedTo;
@override@JsonKey() List<String> get assignedTo {
  if (_assignedTo is EqualUnmodifiableListView) return _assignedTo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_assignedTo);
}


/// Create a copy of CoachPlanDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoachPlanDraftCopyWith<_CoachPlanDraft> get copyWith => __$CoachPlanDraftCopyWithImpl<_CoachPlanDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachPlanDraft&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.level, level) || other.level == level)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.calories, calories) || other.calories == calories)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.imagePublicId, imagePublicId) || other.imagePublicId == imagePublicId)&&const DeepCollectionEquality().equals(other.days, _days)&&const DeepCollectionEquality().equals(other.assignedTo, _assignedTo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,description,categoryId,level,durationMinutes,calories,imageUrl,imagePublicId,const DeepCollectionEquality().hash(_days),const DeepCollectionEquality().hash(_assignedTo));
}

@override
String toString() {
    return 'CoachPlanDraft(id: $id, title: $title, description: $description, categoryId: $categoryId, level: $level, durationMinutes: $durationMinutes, calories: $calories, imageUrl: $imageUrl, imagePublicId: $imagePublicId, days: $days, assignedTo: $assignedTo)';
}


}

/// @nodoc
abstract mixin class _$CoachPlanDraftCopyWith<$Res> implements $CoachPlanDraftCopyWith<$Res> {
  factory _$CoachPlanDraftCopyWith(_CoachPlanDraft value, $Res Function(_CoachPlanDraft) _then) = __$CoachPlanDraftCopyWithImpl;
@override @useResult
$Res call({
 String? id, String title, String description, String? categoryId, String level, int durationMinutes, int calories, String? imageUrl, String? imagePublicId, List<CoachDayDraft> days, List<String> assignedTo
});




}
/// @nodoc
class __$CoachPlanDraftCopyWithImpl<$Res>
    implements _$CoachPlanDraftCopyWith<$Res> {
  __$CoachPlanDraftCopyWithImpl(this._self, this._then);

  final _CoachPlanDraft _self;
  final $Res Function(_CoachPlanDraft) _then;

/// Create a copy of CoachPlanDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? title = null,Object? description = null,Object? categoryId = freezed,Object? level = null,Object? durationMinutes = null,Object? calories = null,Object? imageUrl = freezed,Object? imagePublicId = freezed,Object? days = null,Object? assignedTo = null,}) {
  return _then(_CoachPlanDraft(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,calories: null == calories ? _self.calories : calories // ignore: cast_nullable_to_non_nullable
as int,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,imagePublicId: freezed == imagePublicId ? _self.imagePublicId : imagePublicId // ignore: cast_nullable_to_non_nullable
as String?,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<CoachDayDraft>,assignedTo: null == assignedTo ? _self._assignedTo : assignedTo // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$CoachPlanSummary {

 String get id; String get title; String? get imageUrl; int get days; String get level; int get assignedCount; Map<String, dynamic> get raw;
/// Create a copy of CoachPlanSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoachPlanSummaryCopyWith<CoachPlanSummary> get copyWith => _$CoachPlanSummaryCopyWithImpl<CoachPlanSummary>(this as CoachPlanSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CoachPlanSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoachPlanSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.days, _this.days) || other.days == _this.days)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.assignedCount, _this.assignedCount) || other.assignedCount == _this.assignedCount)&&const DeepCollectionEquality().equals(other.raw, _this.raw));
}


@override
int get hashCode {
  final _this = this as CoachPlanSummary;
  return Object.hash(runtimeType,_this.id,_this.title,_this.imageUrl,_this.days,_this.level,_this.assignedCount,const DeepCollectionEquality().hash(_this.raw));
}

@override
String toString() {
  final _this = this as CoachPlanSummary;
  return 'CoachPlanSummary(id: ${_this.id}, title: ${_this.title}, imageUrl: ${_this.imageUrl}, days: ${_this.days}, level: ${_this.level}, assignedCount: ${_this.assignedCount}, raw: ${_this.raw})';
}


}

/// @nodoc
abstract mixin class $CoachPlanSummaryCopyWith<$Res>  {
  factory $CoachPlanSummaryCopyWith(CoachPlanSummary value, $Res Function(CoachPlanSummary) _then) = _$CoachPlanSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? imageUrl, int days, String level, int assignedCount, Map<String, dynamic> raw
});




}
/// @nodoc
class _$CoachPlanSummaryCopyWithImpl<$Res>
    implements $CoachPlanSummaryCopyWith<$Res> {
  _$CoachPlanSummaryCopyWithImpl(this._self, this._then);

  final CoachPlanSummary _self;
  final $Res Function(CoachPlanSummary) _then;

/// Create a copy of CoachPlanSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? imageUrl = freezed,Object? days = null,Object? level = null,Object? assignedCount = null,Object? raw = null,}) {
  return _then(CoachPlanSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,assignedCount: null == assignedCount ? _self.assignedCount : assignedCount // ignore: cast_nullable_to_non_nullable
as int,raw: null == raw ? _self.raw : raw // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [CoachPlanSummary].
extension CoachPlanSummaryPatterns on CoachPlanSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoachPlanSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoachPlanSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoachPlanSummary value)  $default,){
final _that = this;
switch (_that) {
case _CoachPlanSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoachPlanSummary value)?  $default,){
final _that = this;
switch (_that) {
case _CoachPlanSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? imageUrl,  int days,  String level,  int assignedCount,  Map<String, dynamic> raw)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoachPlanSummary() when $default != null:
return $default(_that.id,_that.title,_that.imageUrl,_that.days,_that.level,_that.assignedCount,_that.raw);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? imageUrl,  int days,  String level,  int assignedCount,  Map<String, dynamic> raw)  $default,) {final _that = this;
switch (_that) {
case _CoachPlanSummary():
return $default(_that.id,_that.title,_that.imageUrl,_that.days,_that.level,_that.assignedCount,_that.raw);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? imageUrl,  int days,  String level,  int assignedCount,  Map<String, dynamic> raw)?  $default,) {final _that = this;
switch (_that) {
case _CoachPlanSummary() when $default != null:
return $default(_that.id,_that.title,_that.imageUrl,_that.days,_that.level,_that.assignedCount,_that.raw);case _:
  return null;

}
}

}

/// @nodoc


class _CoachPlanSummary implements CoachPlanSummary {
  const _CoachPlanSummary({required this.id, required this.title, required this.imageUrl, required this.days, required this.level, required this.assignedCount, required  Map<String, dynamic> raw}): _raw = raw;
  

@override final  String id;
@override final  String title;
@override final  String? imageUrl;
@override final  int days;
@override final  String level;
@override final  int assignedCount;
 final  Map<String, dynamic> _raw;
@override Map<String, dynamic> get raw {
  if (_raw is EqualUnmodifiableMapView) return _raw;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_raw);
}


/// Create a copy of CoachPlanSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoachPlanSummaryCopyWith<_CoachPlanSummary> get copyWith => __$CoachPlanSummaryCopyWithImpl<_CoachPlanSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachPlanSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.days, days) || other.days == days)&&(identical(other.level, level) || other.level == level)&&(identical(other.assignedCount, assignedCount) || other.assignedCount == assignedCount)&&const DeepCollectionEquality().equals(other.raw, _raw));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,imageUrl,days,level,assignedCount,const DeepCollectionEquality().hash(_raw));
}

@override
String toString() {
    return 'CoachPlanSummary(id: $id, title: $title, imageUrl: $imageUrl, days: $days, level: $level, assignedCount: $assignedCount, raw: $raw)';
}


}

/// @nodoc
abstract mixin class _$CoachPlanSummaryCopyWith<$Res> implements $CoachPlanSummaryCopyWith<$Res> {
  factory _$CoachPlanSummaryCopyWith(_CoachPlanSummary value, $Res Function(_CoachPlanSummary) _then) = __$CoachPlanSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? imageUrl, int days, String level, int assignedCount, Map<String, dynamic> raw
});




}
/// @nodoc
class __$CoachPlanSummaryCopyWithImpl<$Res>
    implements _$CoachPlanSummaryCopyWith<$Res> {
  __$CoachPlanSummaryCopyWithImpl(this._self, this._then);

  final _CoachPlanSummary _self;
  final $Res Function(_CoachPlanSummary) _then;

/// Create a copy of CoachPlanSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? imageUrl = freezed,Object? days = null,Object? level = null,Object? assignedCount = null,Object? raw = null,}) {
  return _then(_CoachPlanSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,assignedCount: null == assignedCount ? _self.assignedCount : assignedCount // ignore: cast_nullable_to_non_nullable
as int,raw: null == raw ? _self._raw : raw // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

/// @nodoc
mixin _$CoachClient {

 String get id; String get name; String? get image;
/// Create a copy of CoachClient
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoachClientCopyWith<CoachClient> get copyWith => _$CoachClientCopyWithImpl<CoachClient>(this as CoachClient, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CoachClient;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoachClient&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.image, _this.image) || other.image == _this.image));
}


@override
int get hashCode {
  final _this = this as CoachClient;
  return Object.hash(runtimeType,_this.id,_this.name,_this.image);
}

@override
String toString() {
  final _this = this as CoachClient;
  return 'CoachClient(id: ${_this.id}, name: ${_this.name}, image: ${_this.image})';
}


}

/// @nodoc
abstract mixin class $CoachClientCopyWith<$Res>  {
  factory $CoachClientCopyWith(CoachClient value, $Res Function(CoachClient) _then) = _$CoachClientCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? image
});




}
/// @nodoc
class _$CoachClientCopyWithImpl<$Res>
    implements $CoachClientCopyWith<$Res> {
  _$CoachClientCopyWithImpl(this._self, this._then);

  final CoachClient _self;
  final $Res Function(CoachClient) _then;

/// Create a copy of CoachClient
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? image = freezed,}) {
  return _then(CoachClient(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CoachClient].
extension CoachClientPatterns on CoachClient {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoachClient value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoachClient() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoachClient value)  $default,){
final _that = this;
switch (_that) {
case _CoachClient():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoachClient value)?  $default,){
final _that = this;
switch (_that) {
case _CoachClient() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? image)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoachClient() when $default != null:
return $default(_that.id,_that.name,_that.image);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? image)  $default,) {final _that = this;
switch (_that) {
case _CoachClient():
return $default(_that.id,_that.name,_that.image);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? image)?  $default,) {final _that = this;
switch (_that) {
case _CoachClient() when $default != null:
return $default(_that.id,_that.name,_that.image);case _:
  return null;

}
}

}

/// @nodoc


class _CoachClient implements CoachClient {
  const _CoachClient({required this.id, required this.name, this.image});
  

@override final  String id;
@override final  String name;
@override final  String? image;

/// Create a copy of CoachClient
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoachClientCopyWith<_CoachClient> get copyWith => __$CoachClientCopyWithImpl<_CoachClient>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachClient&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.image, image) || other.image == image));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,image);
}

@override
String toString() {
    return 'CoachClient(id: $id, name: $name, image: $image)';
}


}

/// @nodoc
abstract mixin class _$CoachClientCopyWith<$Res> implements $CoachClientCopyWith<$Res> {
  factory _$CoachClientCopyWith(_CoachClient value, $Res Function(_CoachClient) _then) = __$CoachClientCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? image
});




}
/// @nodoc
class __$CoachClientCopyWithImpl<$Res>
    implements _$CoachClientCopyWith<$Res> {
  __$CoachClientCopyWithImpl(this._self, this._then);

  final _CoachClient _self;
  final $Res Function(_CoachClient) _then;

/// Create a copy of CoachClient
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? image = freezed,}) {
  return _then(_CoachClient(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$InactiveClient {

 CoachClient get client; int? get daysInactive; DateTime? get lastActivityAt;
/// Create a copy of InactiveClient
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InactiveClientCopyWith<InactiveClient> get copyWith => _$InactiveClientCopyWithImpl<InactiveClient>(this as InactiveClient, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InactiveClient;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InactiveClient&&(identical(other.client, _this.client) || other.client == _this.client)&&(identical(other.daysInactive, _this.daysInactive) || other.daysInactive == _this.daysInactive)&&(identical(other.lastActivityAt, _this.lastActivityAt) || other.lastActivityAt == _this.lastActivityAt));
}


@override
int get hashCode {
  final _this = this as InactiveClient;
  return Object.hash(runtimeType,_this.client,_this.daysInactive,_this.lastActivityAt);
}

@override
String toString() {
  final _this = this as InactiveClient;
  return 'InactiveClient(client: ${_this.client}, daysInactive: ${_this.daysInactive}, lastActivityAt: ${_this.lastActivityAt})';
}


}

/// @nodoc
abstract mixin class $InactiveClientCopyWith<$Res>  {
  factory $InactiveClientCopyWith(InactiveClient value, $Res Function(InactiveClient) _then) = _$InactiveClientCopyWithImpl;
@useResult
$Res call({
 CoachClient client, int? daysInactive, DateTime? lastActivityAt
});


$CoachClientCopyWith<$Res> get client;

}
/// @nodoc
class _$InactiveClientCopyWithImpl<$Res>
    implements $InactiveClientCopyWith<$Res> {
  _$InactiveClientCopyWithImpl(this._self, this._then);

  final InactiveClient _self;
  final $Res Function(InactiveClient) _then;

/// Create a copy of InactiveClient
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? client = null,Object? daysInactive = freezed,Object? lastActivityAt = freezed,}) {
  return _then(InactiveClient(
client: null == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as CoachClient,daysInactive: freezed == daysInactive ? _self.daysInactive : daysInactive // ignore: cast_nullable_to_non_nullable
as int?,lastActivityAt: freezed == lastActivityAt ? _self.lastActivityAt : lastActivityAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of InactiveClient
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoachClientCopyWith<$Res> get client {
  
  return $CoachClientCopyWith<$Res>(_self.client, (value) {
    return _then(_self.copyWith(client: value));
  });
}
}


/// Adds pattern-matching-related methods to [InactiveClient].
extension InactiveClientPatterns on InactiveClient {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InactiveClient value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InactiveClient() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InactiveClient value)  $default,){
final _that = this;
switch (_that) {
case _InactiveClient():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InactiveClient value)?  $default,){
final _that = this;
switch (_that) {
case _InactiveClient() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CoachClient client,  int? daysInactive,  DateTime? lastActivityAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InactiveClient() when $default != null:
return $default(_that.client,_that.daysInactive,_that.lastActivityAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CoachClient client,  int? daysInactive,  DateTime? lastActivityAt)  $default,) {final _that = this;
switch (_that) {
case _InactiveClient():
return $default(_that.client,_that.daysInactive,_that.lastActivityAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CoachClient client,  int? daysInactive,  DateTime? lastActivityAt)?  $default,) {final _that = this;
switch (_that) {
case _InactiveClient() when $default != null:
return $default(_that.client,_that.daysInactive,_that.lastActivityAt);case _:
  return null;

}
}

}

/// @nodoc


class _InactiveClient implements InactiveClient {
  const _InactiveClient({required this.client, this.daysInactive, this.lastActivityAt});
  

@override final  CoachClient client;
@override final  int? daysInactive;
@override final  DateTime? lastActivityAt;

/// Create a copy of InactiveClient
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InactiveClientCopyWith<_InactiveClient> get copyWith => __$InactiveClientCopyWithImpl<_InactiveClient>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InactiveClient&&(identical(other.client, client) || other.client == client)&&(identical(other.daysInactive, daysInactive) || other.daysInactive == daysInactive)&&(identical(other.lastActivityAt, lastActivityAt) || other.lastActivityAt == lastActivityAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,client,daysInactive,lastActivityAt);
}

@override
String toString() {
    return 'InactiveClient(client: $client, daysInactive: $daysInactive, lastActivityAt: $lastActivityAt)';
}


}

/// @nodoc
abstract mixin class _$InactiveClientCopyWith<$Res> implements $InactiveClientCopyWith<$Res> {
  factory _$InactiveClientCopyWith(_InactiveClient value, $Res Function(_InactiveClient) _then) = __$InactiveClientCopyWithImpl;
@override @useResult
$Res call({
 CoachClient client, int? daysInactive, DateTime? lastActivityAt
});


@override $CoachClientCopyWith<$Res> get client;

}
/// @nodoc
class __$InactiveClientCopyWithImpl<$Res>
    implements _$InactiveClientCopyWith<$Res> {
  __$InactiveClientCopyWithImpl(this._self, this._then);

  final _InactiveClient _self;
  final $Res Function(_InactiveClient) _then;

/// Create a copy of InactiveClient
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? client = null,Object? daysInactive = freezed,Object? lastActivityAt = freezed,}) {
  return _then(_InactiveClient(
client: null == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as CoachClient,daysInactive: freezed == daysInactive ? _self.daysInactive : daysInactive // ignore: cast_nullable_to_non_nullable
as int?,lastActivityAt: freezed == lastActivityAt ? _self.lastActivityAt : lastActivityAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of InactiveClient
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoachClientCopyWith<$Res> get client {
  
  return $CoachClientCopyWith<$Res>(_self.client, (value) {
    return _then(_self.copyWith(client: value));
  });
}
}

// dart format on
