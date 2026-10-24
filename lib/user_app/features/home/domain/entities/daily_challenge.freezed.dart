// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'daily_challenge.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChallengeTaskEntity {

 String get buttonTitle; String get title; String get id; ChallengeTaskEntityStatus get status;
/// Create a copy of ChallengeTaskEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChallengeTaskEntityCopyWith<ChallengeTaskEntity> get copyWith => _$ChallengeTaskEntityCopyWithImpl<ChallengeTaskEntity>(this as ChallengeTaskEntity, _$identity);

  /// Serializes this ChallengeTaskEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChallengeTaskEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChallengeTaskEntity&&(identical(other.buttonTitle, _this.buttonTitle) || other.buttonTitle == _this.buttonTitle)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChallengeTaskEntity;
  return Object.hash(runtimeType,_this.buttonTitle,_this.title,_this.id,_this.status);
}

@override
String toString() {
  final _this = this as ChallengeTaskEntity;
  return 'ChallengeTaskEntity(buttonTitle: ${_this.buttonTitle}, title: ${_this.title}, id: ${_this.id}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $ChallengeTaskEntityCopyWith<$Res>  {
  factory $ChallengeTaskEntityCopyWith(ChallengeTaskEntity value, $Res Function(ChallengeTaskEntity) _then) = _$ChallengeTaskEntityCopyWithImpl;
@useResult
$Res call({
 String buttonTitle, String title, String id, ChallengeTaskEntityStatus status
});




}
/// @nodoc
class _$ChallengeTaskEntityCopyWithImpl<$Res>
    implements $ChallengeTaskEntityCopyWith<$Res> {
  _$ChallengeTaskEntityCopyWithImpl(this._self, this._then);

  final ChallengeTaskEntity _self;
  final $Res Function(ChallengeTaskEntity) _then;

/// Create a copy of ChallengeTaskEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? buttonTitle = null,Object? title = null,Object? id = null,Object? status = null,}) {
  return _then(ChallengeTaskEntity(
buttonTitle: null == buttonTitle ? _self.buttonTitle : buttonTitle // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ChallengeTaskEntityStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [ChallengeTaskEntity].
extension ChallengeTaskEntityPatterns on ChallengeTaskEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChallengeTaskEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChallengeTaskEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChallengeTaskEntity value)  $default,){
final _that = this;
switch (_that) {
case _ChallengeTaskEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChallengeTaskEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ChallengeTaskEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String buttonTitle,  String title,  String id,  ChallengeTaskEntityStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChallengeTaskEntity() when $default != null:
return $default(_that.buttonTitle,_that.title,_that.id,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String buttonTitle,  String title,  String id,  ChallengeTaskEntityStatus status)  $default,) {final _that = this;
switch (_that) {
case _ChallengeTaskEntity():
return $default(_that.buttonTitle,_that.title,_that.id,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String buttonTitle,  String title,  String id,  ChallengeTaskEntityStatus status)?  $default,) {final _that = this;
switch (_that) {
case _ChallengeTaskEntity() when $default != null:
return $default(_that.buttonTitle,_that.title,_that.id,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChallengeTaskEntity implements ChallengeTaskEntity {
  const _ChallengeTaskEntity({required this.buttonTitle, required this.title, required this.id, required this.status});
  factory _ChallengeTaskEntity.fromJson(Map<String, dynamic> json) => _$ChallengeTaskEntityFromJson(json);

@override final  String buttonTitle;
@override final  String title;
@override final  String id;
@override final  ChallengeTaskEntityStatus status;

/// Create a copy of ChallengeTaskEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChallengeTaskEntityCopyWith<_ChallengeTaskEntity> get copyWith => __$ChallengeTaskEntityCopyWithImpl<_ChallengeTaskEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChallengeTaskEntityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChallengeTaskEntity&&(identical(other.buttonTitle, buttonTitle) || other.buttonTitle == buttonTitle)&&(identical(other.title, title) || other.title == title)&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,buttonTitle,title,id,status);
}

@override
String toString() {
    return 'ChallengeTaskEntity(buttonTitle: $buttonTitle, title: $title, id: $id, status: $status)';
}


}

/// @nodoc
abstract mixin class _$ChallengeTaskEntityCopyWith<$Res> implements $ChallengeTaskEntityCopyWith<$Res> {
  factory _$ChallengeTaskEntityCopyWith(_ChallengeTaskEntity value, $Res Function(_ChallengeTaskEntity) _then) = __$ChallengeTaskEntityCopyWithImpl;
@override @useResult
$Res call({
 String buttonTitle, String title, String id, ChallengeTaskEntityStatus status
});




}
/// @nodoc
class __$ChallengeTaskEntityCopyWithImpl<$Res>
    implements _$ChallengeTaskEntityCopyWith<$Res> {
  __$ChallengeTaskEntityCopyWithImpl(this._self, this._then);

  final _ChallengeTaskEntity _self;
  final $Res Function(_ChallengeTaskEntity) _then;

/// Create a copy of ChallengeTaskEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? buttonTitle = null,Object? title = null,Object? id = null,Object? status = null,}) {
  return _then(_ChallengeTaskEntity(
buttonTitle: null == buttonTitle ? _self.buttonTitle : buttonTitle // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ChallengeTaskEntityStatus,
  ));
}


}


/// @nodoc
mixin _$DailyChallengeEntity {

 DateTime get date; int get streak; String get title; String get goal; int get durationInMinutes; String get difficulty; List<ChallengeTaskEntity> get tasks; ChallengeStatus get challengeStatus; String get id;
/// Create a copy of DailyChallengeEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyChallengeEntityCopyWith<DailyChallengeEntity> get copyWith => _$DailyChallengeEntityCopyWithImpl<DailyChallengeEntity>(this as DailyChallengeEntity, _$identity);

  /// Serializes this DailyChallengeEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DailyChallengeEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyChallengeEntity&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.streak, _this.streak) || other.streak == _this.streak)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.goal, _this.goal) || other.goal == _this.goal)&&(identical(other.durationInMinutes, _this.durationInMinutes) || other.durationInMinutes == _this.durationInMinutes)&&(identical(other.difficulty, _this.difficulty) || other.difficulty == _this.difficulty)&&const DeepCollectionEquality().equals(other.tasks, _this.tasks)&&(identical(other.challengeStatus, _this.challengeStatus) || other.challengeStatus == _this.challengeStatus)&&(identical(other.id, _this.id) || other.id == _this.id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DailyChallengeEntity;
  return Object.hash(runtimeType,_this.date,_this.streak,_this.title,_this.goal,_this.durationInMinutes,_this.difficulty,const DeepCollectionEquality().hash(_this.tasks),_this.challengeStatus,_this.id);
}

@override
String toString() {
  final _this = this as DailyChallengeEntity;
  return 'DailyChallengeEntity(date: ${_this.date}, streak: ${_this.streak}, title: ${_this.title}, goal: ${_this.goal}, durationInMinutes: ${_this.durationInMinutes}, difficulty: ${_this.difficulty}, tasks: ${_this.tasks}, challengeStatus: ${_this.challengeStatus}, id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $DailyChallengeEntityCopyWith<$Res>  {
  factory $DailyChallengeEntityCopyWith(DailyChallengeEntity value, $Res Function(DailyChallengeEntity) _then) = _$DailyChallengeEntityCopyWithImpl;
@useResult
$Res call({
 DateTime date, int streak, String title, String goal, int durationInMinutes, String difficulty, List<ChallengeTaskEntity> tasks, ChallengeStatus challengeStatus, String id
});




}
/// @nodoc
class _$DailyChallengeEntityCopyWithImpl<$Res>
    implements $DailyChallengeEntityCopyWith<$Res> {
  _$DailyChallengeEntityCopyWithImpl(this._self, this._then);

  final DailyChallengeEntity _self;
  final $Res Function(DailyChallengeEntity) _then;

/// Create a copy of DailyChallengeEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? streak = null,Object? title = null,Object? goal = null,Object? durationInMinutes = null,Object? difficulty = null,Object? tasks = null,Object? challengeStatus = null,Object? id = null,}) {
  return _then(DailyChallengeEntity(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as String,durationInMinutes: null == durationInMinutes ? _self.durationInMinutes : durationInMinutes // ignore: cast_nullable_to_non_nullable
as int,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,tasks: null == tasks ? _self.tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<ChallengeTaskEntity>,challengeStatus: null == challengeStatus ? _self.challengeStatus : challengeStatus // ignore: cast_nullable_to_non_nullable
as ChallengeStatus,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DailyChallengeEntity].
extension DailyChallengeEntityPatterns on DailyChallengeEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyChallengeEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyChallengeEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyChallengeEntity value)  $default,){
final _that = this;
switch (_that) {
case _DailyChallengeEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyChallengeEntity value)?  $default,){
final _that = this;
switch (_that) {
case _DailyChallengeEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  int streak,  String title,  String goal,  int durationInMinutes,  String difficulty,  List<ChallengeTaskEntity> tasks,  ChallengeStatus challengeStatus,  String id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyChallengeEntity() when $default != null:
return $default(_that.date,_that.streak,_that.title,_that.goal,_that.durationInMinutes,_that.difficulty,_that.tasks,_that.challengeStatus,_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  int streak,  String title,  String goal,  int durationInMinutes,  String difficulty,  List<ChallengeTaskEntity> tasks,  ChallengeStatus challengeStatus,  String id)  $default,) {final _that = this;
switch (_that) {
case _DailyChallengeEntity():
return $default(_that.date,_that.streak,_that.title,_that.goal,_that.durationInMinutes,_that.difficulty,_that.tasks,_that.challengeStatus,_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  int streak,  String title,  String goal,  int durationInMinutes,  String difficulty,  List<ChallengeTaskEntity> tasks,  ChallengeStatus challengeStatus,  String id)?  $default,) {final _that = this;
switch (_that) {
case _DailyChallengeEntity() when $default != null:
return $default(_that.date,_that.streak,_that.title,_that.goal,_that.durationInMinutes,_that.difficulty,_that.tasks,_that.challengeStatus,_that.id);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DailyChallengeEntity extends DailyChallengeEntity {
  const _DailyChallengeEntity({required this.date, required this.streak, required this.title, required this.goal, required this.durationInMinutes, required this.difficulty, required  List<ChallengeTaskEntity> tasks, required this.challengeStatus, required this.id}): _tasks = tasks,super._();
  factory _DailyChallengeEntity.fromJson(Map<String, dynamic> json) => _$DailyChallengeEntityFromJson(json);

@override final  DateTime date;
@override final  int streak;
@override final  String title;
@override final  String goal;
@override final  int durationInMinutes;
@override final  String difficulty;
 final  List<ChallengeTaskEntity> _tasks;
@override List<ChallengeTaskEntity> get tasks {
  if (_tasks is EqualUnmodifiableListView) return _tasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasks);
}

@override final  ChallengeStatus challengeStatus;
@override final  String id;

/// Create a copy of DailyChallengeEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyChallengeEntityCopyWith<_DailyChallengeEntity> get copyWith => __$DailyChallengeEntityCopyWithImpl<_DailyChallengeEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DailyChallengeEntityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyChallengeEntity&&(identical(other.date, date) || other.date == date)&&(identical(other.streak, streak) || other.streak == streak)&&(identical(other.title, title) || other.title == title)&&(identical(other.goal, goal) || other.goal == goal)&&(identical(other.durationInMinutes, durationInMinutes) || other.durationInMinutes == durationInMinutes)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&const DeepCollectionEquality().equals(other.tasks, _tasks)&&(identical(other.challengeStatus, challengeStatus) || other.challengeStatus == challengeStatus)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,streak,title,goal,durationInMinutes,difficulty,const DeepCollectionEquality().hash(_tasks),challengeStatus,id);
}

@override
String toString() {
    return 'DailyChallengeEntity(date: $date, streak: $streak, title: $title, goal: $goal, durationInMinutes: $durationInMinutes, difficulty: $difficulty, tasks: $tasks, challengeStatus: $challengeStatus, id: $id)';
}


}

/// @nodoc
abstract mixin class _$DailyChallengeEntityCopyWith<$Res> implements $DailyChallengeEntityCopyWith<$Res> {
  factory _$DailyChallengeEntityCopyWith(_DailyChallengeEntity value, $Res Function(_DailyChallengeEntity) _then) = __$DailyChallengeEntityCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, int streak, String title, String goal, int durationInMinutes, String difficulty, List<ChallengeTaskEntity> tasks, ChallengeStatus challengeStatus, String id
});




}
/// @nodoc
class __$DailyChallengeEntityCopyWithImpl<$Res>
    implements _$DailyChallengeEntityCopyWith<$Res> {
  __$DailyChallengeEntityCopyWithImpl(this._self, this._then);

  final _DailyChallengeEntity _self;
  final $Res Function(_DailyChallengeEntity) _then;

/// Create a copy of DailyChallengeEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? streak = null,Object? title = null,Object? goal = null,Object? durationInMinutes = null,Object? difficulty = null,Object? tasks = null,Object? challengeStatus = null,Object? id = null,}) {
  return _then(_DailyChallengeEntity(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as String,durationInMinutes: null == durationInMinutes ? _self.durationInMinutes : durationInMinutes // ignore: cast_nullable_to_non_nullable
as int,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,tasks: null == tasks ? _self._tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<ChallengeTaskEntity>,challengeStatus: null == challengeStatus ? _self.challengeStatus : challengeStatus // ignore: cast_nullable_to_non_nullable
as ChallengeStatus,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
