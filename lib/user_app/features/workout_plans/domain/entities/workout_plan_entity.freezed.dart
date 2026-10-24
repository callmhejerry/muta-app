// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workout_plan_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WorkoutPlanEntity {

 String get id; String get title; String get description; WorkoutCategoryEntity get category; int get caloriesToBurn; int get users; int get rating; int get averageTimeInMinutes; String? get image; List<DailyWorkoutPlanEntity> get dailyWorkoutPlan;
/// Create a copy of WorkoutPlanEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkoutPlanEntityCopyWith<WorkoutPlanEntity> get copyWith => _$WorkoutPlanEntityCopyWithImpl<WorkoutPlanEntity>(this as WorkoutPlanEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WorkoutPlanEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkoutPlanEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.caloriesToBurn, _this.caloriesToBurn) || other.caloriesToBurn == _this.caloriesToBurn)&&(identical(other.users, _this.users) || other.users == _this.users)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.averageTimeInMinutes, _this.averageTimeInMinutes) || other.averageTimeInMinutes == _this.averageTimeInMinutes)&&(identical(other.image, _this.image) || other.image == _this.image)&&const DeepCollectionEquality().equals(other.dailyWorkoutPlan, _this.dailyWorkoutPlan));
}


@override
int get hashCode {
  final _this = this as WorkoutPlanEntity;
  return Object.hash(runtimeType,_this.id,_this.title,_this.description,_this.category,_this.caloriesToBurn,_this.users,_this.rating,_this.averageTimeInMinutes,_this.image,const DeepCollectionEquality().hash(_this.dailyWorkoutPlan));
}

@override
String toString() {
  final _this = this as WorkoutPlanEntity;
  return 'WorkoutPlanEntity(id: ${_this.id}, title: ${_this.title}, description: ${_this.description}, category: ${_this.category}, caloriesToBurn: ${_this.caloriesToBurn}, users: ${_this.users}, rating: ${_this.rating}, averageTimeInMinutes: ${_this.averageTimeInMinutes}, image: ${_this.image}, dailyWorkoutPlan: ${_this.dailyWorkoutPlan})';
}


}

/// @nodoc
abstract mixin class $WorkoutPlanEntityCopyWith<$Res>  {
  factory $WorkoutPlanEntityCopyWith(WorkoutPlanEntity value, $Res Function(WorkoutPlanEntity) _then) = _$WorkoutPlanEntityCopyWithImpl;
@useResult
$Res call({
 String id, String title, String description, WorkoutCategoryEntity category, int caloriesToBurn, int users, int rating, int averageTimeInMinutes, String? image, List<DailyWorkoutPlanEntity> dailyWorkoutPlan
});


$WorkoutCategoryEntityCopyWith<$Res> get category;

}
/// @nodoc
class _$WorkoutPlanEntityCopyWithImpl<$Res>
    implements $WorkoutPlanEntityCopyWith<$Res> {
  _$WorkoutPlanEntityCopyWithImpl(this._self, this._then);

  final WorkoutPlanEntity _self;
  final $Res Function(WorkoutPlanEntity) _then;

/// Create a copy of WorkoutPlanEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = null,Object? category = null,Object? caloriesToBurn = null,Object? users = null,Object? rating = null,Object? averageTimeInMinutes = null,Object? image = freezed,Object? dailyWorkoutPlan = null,}) {
  return _then(WorkoutPlanEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as WorkoutCategoryEntity,caloriesToBurn: null == caloriesToBurn ? _self.caloriesToBurn : caloriesToBurn // ignore: cast_nullable_to_non_nullable
as int,users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as int,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,averageTimeInMinutes: null == averageTimeInMinutes ? _self.averageTimeInMinutes : averageTimeInMinutes // ignore: cast_nullable_to_non_nullable
as int,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,dailyWorkoutPlan: null == dailyWorkoutPlan ? _self.dailyWorkoutPlan : dailyWorkoutPlan // ignore: cast_nullable_to_non_nullable
as List<DailyWorkoutPlanEntity>,
  ));
}
/// Create a copy of WorkoutPlanEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkoutCategoryEntityCopyWith<$Res> get category {
  
  return $WorkoutCategoryEntityCopyWith<$Res>(_self.category, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}


/// Adds pattern-matching-related methods to [WorkoutPlanEntity].
extension WorkoutPlanEntityPatterns on WorkoutPlanEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkoutPlanEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkoutPlanEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkoutPlanEntity value)  $default,){
final _that = this;
switch (_that) {
case _WorkoutPlanEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkoutPlanEntity value)?  $default,){
final _that = this;
switch (_that) {
case _WorkoutPlanEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String description,  WorkoutCategoryEntity category,  int caloriesToBurn,  int users,  int rating,  int averageTimeInMinutes,  String? image,  List<DailyWorkoutPlanEntity> dailyWorkoutPlan)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkoutPlanEntity() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.category,_that.caloriesToBurn,_that.users,_that.rating,_that.averageTimeInMinutes,_that.image,_that.dailyWorkoutPlan);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String description,  WorkoutCategoryEntity category,  int caloriesToBurn,  int users,  int rating,  int averageTimeInMinutes,  String? image,  List<DailyWorkoutPlanEntity> dailyWorkoutPlan)  $default,) {final _that = this;
switch (_that) {
case _WorkoutPlanEntity():
return $default(_that.id,_that.title,_that.description,_that.category,_that.caloriesToBurn,_that.users,_that.rating,_that.averageTimeInMinutes,_that.image,_that.dailyWorkoutPlan);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String description,  WorkoutCategoryEntity category,  int caloriesToBurn,  int users,  int rating,  int averageTimeInMinutes,  String? image,  List<DailyWorkoutPlanEntity> dailyWorkoutPlan)?  $default,) {final _that = this;
switch (_that) {
case _WorkoutPlanEntity() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.category,_that.caloriesToBurn,_that.users,_that.rating,_that.averageTimeInMinutes,_that.image,_that.dailyWorkoutPlan);case _:
  return null;

}
}

}

/// @nodoc


class _WorkoutPlanEntity extends WorkoutPlanEntity {
  const _WorkoutPlanEntity({required this.id, required this.title, required this.description, required this.category, required this.caloriesToBurn, required this.users, required this.rating, required this.averageTimeInMinutes, this.image, required  List<DailyWorkoutPlanEntity> dailyWorkoutPlan}): _dailyWorkoutPlan = dailyWorkoutPlan,super._();
  

@override final  String id;
@override final  String title;
@override final  String description;
@override final  WorkoutCategoryEntity category;
@override final  int caloriesToBurn;
@override final  int users;
@override final  int rating;
@override final  int averageTimeInMinutes;
@override final  String? image;
 final  List<DailyWorkoutPlanEntity> _dailyWorkoutPlan;
@override List<DailyWorkoutPlanEntity> get dailyWorkoutPlan {
  if (_dailyWorkoutPlan is EqualUnmodifiableListView) return _dailyWorkoutPlan;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dailyWorkoutPlan);
}


/// Create a copy of WorkoutPlanEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkoutPlanEntityCopyWith<_WorkoutPlanEntity> get copyWith => __$WorkoutPlanEntityCopyWithImpl<_WorkoutPlanEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkoutPlanEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.category, category) || other.category == category)&&(identical(other.caloriesToBurn, caloriesToBurn) || other.caloriesToBurn == caloriesToBurn)&&(identical(other.users, users) || other.users == users)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.averageTimeInMinutes, averageTimeInMinutes) || other.averageTimeInMinutes == averageTimeInMinutes)&&(identical(other.image, image) || other.image == image)&&const DeepCollectionEquality().equals(other.dailyWorkoutPlan, _dailyWorkoutPlan));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,description,category,caloriesToBurn,users,rating,averageTimeInMinutes,image,const DeepCollectionEquality().hash(_dailyWorkoutPlan));
}

@override
String toString() {
    return 'WorkoutPlanEntity(id: $id, title: $title, description: $description, category: $category, caloriesToBurn: $caloriesToBurn, users: $users, rating: $rating, averageTimeInMinutes: $averageTimeInMinutes, image: $image, dailyWorkoutPlan: $dailyWorkoutPlan)';
}


}

/// @nodoc
abstract mixin class _$WorkoutPlanEntityCopyWith<$Res> implements $WorkoutPlanEntityCopyWith<$Res> {
  factory _$WorkoutPlanEntityCopyWith(_WorkoutPlanEntity value, $Res Function(_WorkoutPlanEntity) _then) = __$WorkoutPlanEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String description, WorkoutCategoryEntity category, int caloriesToBurn, int users, int rating, int averageTimeInMinutes, String? image, List<DailyWorkoutPlanEntity> dailyWorkoutPlan
});


@override $WorkoutCategoryEntityCopyWith<$Res> get category;

}
/// @nodoc
class __$WorkoutPlanEntityCopyWithImpl<$Res>
    implements _$WorkoutPlanEntityCopyWith<$Res> {
  __$WorkoutPlanEntityCopyWithImpl(this._self, this._then);

  final _WorkoutPlanEntity _self;
  final $Res Function(_WorkoutPlanEntity) _then;

/// Create a copy of WorkoutPlanEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? category = null,Object? caloriesToBurn = null,Object? users = null,Object? rating = null,Object? averageTimeInMinutes = null,Object? image = freezed,Object? dailyWorkoutPlan = null,}) {
  return _then(_WorkoutPlanEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as WorkoutCategoryEntity,caloriesToBurn: null == caloriesToBurn ? _self.caloriesToBurn : caloriesToBurn // ignore: cast_nullable_to_non_nullable
as int,users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as int,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,averageTimeInMinutes: null == averageTimeInMinutes ? _self.averageTimeInMinutes : averageTimeInMinutes // ignore: cast_nullable_to_non_nullable
as int,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,dailyWorkoutPlan: null == dailyWorkoutPlan ? _self._dailyWorkoutPlan : dailyWorkoutPlan // ignore: cast_nullable_to_non_nullable
as List<DailyWorkoutPlanEntity>,
  ));
}

/// Create a copy of WorkoutPlanEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkoutCategoryEntityCopyWith<$Res> get category {
  
  return $WorkoutCategoryEntityCopyWith<$Res>(_self.category, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}

// dart format on
