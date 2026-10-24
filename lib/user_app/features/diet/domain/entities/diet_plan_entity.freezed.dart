// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'diet_plan_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DietPlanEntity {

 String get id; String get planTitle; String get planDescription; num get calories; int get rating; int get users; String? get image; List<String> get tags; DietCategoryEntity get category; int get days; List<DailyMealBreakdownEntity> get organizedMealPlans;
/// Create a copy of DietPlanEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DietPlanEntityCopyWith<DietPlanEntity> get copyWith => _$DietPlanEntityCopyWithImpl<DietPlanEntity>(this as DietPlanEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DietPlanEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DietPlanEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.planTitle, _this.planTitle) || other.planTitle == _this.planTitle)&&(identical(other.planDescription, _this.planDescription) || other.planDescription == _this.planDescription)&&(identical(other.calories, _this.calories) || other.calories == _this.calories)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.users, _this.users) || other.users == _this.users)&&(identical(other.image, _this.image) || other.image == _this.image)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.days, _this.days) || other.days == _this.days)&&const DeepCollectionEquality().equals(other.organizedMealPlans, _this.organizedMealPlans));
}


@override
int get hashCode {
  final _this = this as DietPlanEntity;
  return Object.hash(runtimeType,_this.id,_this.planTitle,_this.planDescription,_this.calories,_this.rating,_this.users,_this.image,const DeepCollectionEquality().hash(_this.tags),_this.category,_this.days,const DeepCollectionEquality().hash(_this.organizedMealPlans));
}

@override
String toString() {
  final _this = this as DietPlanEntity;
  return 'DietPlanEntity(id: ${_this.id}, planTitle: ${_this.planTitle}, planDescription: ${_this.planDescription}, calories: ${_this.calories}, rating: ${_this.rating}, users: ${_this.users}, image: ${_this.image}, tags: ${_this.tags}, category: ${_this.category}, days: ${_this.days}, organizedMealPlans: ${_this.organizedMealPlans})';
}


}

/// @nodoc
abstract mixin class $DietPlanEntityCopyWith<$Res>  {
  factory $DietPlanEntityCopyWith(DietPlanEntity value, $Res Function(DietPlanEntity) _then) = _$DietPlanEntityCopyWithImpl;
@useResult
$Res call({
 String id, String planTitle, String planDescription, num calories, int rating, int users, String? image, List<String> tags, DietCategoryEntity category, int days, List<DailyMealBreakdownEntity> organizedMealPlans
});


$DietCategoryEntityCopyWith<$Res> get category;

}
/// @nodoc
class _$DietPlanEntityCopyWithImpl<$Res>
    implements $DietPlanEntityCopyWith<$Res> {
  _$DietPlanEntityCopyWithImpl(this._self, this._then);

  final DietPlanEntity _self;
  final $Res Function(DietPlanEntity) _then;

/// Create a copy of DietPlanEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? planTitle = null,Object? planDescription = null,Object? calories = null,Object? rating = null,Object? users = null,Object? image = freezed,Object? tags = null,Object? category = null,Object? days = null,Object? organizedMealPlans = null,}) {
  return _then(DietPlanEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,planTitle: null == planTitle ? _self.planTitle : planTitle // ignore: cast_nullable_to_non_nullable
as String,planDescription: null == planDescription ? _self.planDescription : planDescription // ignore: cast_nullable_to_non_nullable
as String,calories: null == calories ? _self.calories : calories // ignore: cast_nullable_to_non_nullable
as num,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as int,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as DietCategoryEntity,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,organizedMealPlans: null == organizedMealPlans ? _self.organizedMealPlans : organizedMealPlans // ignore: cast_nullable_to_non_nullable
as List<DailyMealBreakdownEntity>,
  ));
}
/// Create a copy of DietPlanEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DietCategoryEntityCopyWith<$Res> get category {
  
  return $DietCategoryEntityCopyWith<$Res>(_self.category, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}


/// Adds pattern-matching-related methods to [DietPlanEntity].
extension DietPlanEntityPatterns on DietPlanEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DietPlanEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DietPlanEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DietPlanEntity value)  $default,){
final _that = this;
switch (_that) {
case _DietPlanEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DietPlanEntity value)?  $default,){
final _that = this;
switch (_that) {
case _DietPlanEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String planTitle,  String planDescription,  num calories,  int rating,  int users,  String? image,  List<String> tags,  DietCategoryEntity category,  int days,  List<DailyMealBreakdownEntity> organizedMealPlans)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DietPlanEntity() when $default != null:
return $default(_that.id,_that.planTitle,_that.planDescription,_that.calories,_that.rating,_that.users,_that.image,_that.tags,_that.category,_that.days,_that.organizedMealPlans);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String planTitle,  String planDescription,  num calories,  int rating,  int users,  String? image,  List<String> tags,  DietCategoryEntity category,  int days,  List<DailyMealBreakdownEntity> organizedMealPlans)  $default,) {final _that = this;
switch (_that) {
case _DietPlanEntity():
return $default(_that.id,_that.planTitle,_that.planDescription,_that.calories,_that.rating,_that.users,_that.image,_that.tags,_that.category,_that.days,_that.organizedMealPlans);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String planTitle,  String planDescription,  num calories,  int rating,  int users,  String? image,  List<String> tags,  DietCategoryEntity category,  int days,  List<DailyMealBreakdownEntity> organizedMealPlans)?  $default,) {final _that = this;
switch (_that) {
case _DietPlanEntity() when $default != null:
return $default(_that.id,_that.planTitle,_that.planDescription,_that.calories,_that.rating,_that.users,_that.image,_that.tags,_that.category,_that.days,_that.organizedMealPlans);case _:
  return null;

}
}

}

/// @nodoc


class _DietPlanEntity extends DietPlanEntity {
  const _DietPlanEntity({required this.id, required this.planTitle, required this.planDescription, required this.calories, required this.rating, required this.users, required this.image, required  List<String> tags, required this.category, required this.days, required  List<DailyMealBreakdownEntity> organizedMealPlans}): _tags = tags,_organizedMealPlans = organizedMealPlans,super._();
  

@override final  String id;
@override final  String planTitle;
@override final  String planDescription;
@override final  num calories;
@override final  int rating;
@override final  int users;
@override final  String? image;
 final  List<String> _tags;
@override List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override final  DietCategoryEntity category;
@override final  int days;
 final  List<DailyMealBreakdownEntity> _organizedMealPlans;
@override List<DailyMealBreakdownEntity> get organizedMealPlans {
  if (_organizedMealPlans is EqualUnmodifiableListView) return _organizedMealPlans;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_organizedMealPlans);
}


/// Create a copy of DietPlanEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DietPlanEntityCopyWith<_DietPlanEntity> get copyWith => __$DietPlanEntityCopyWithImpl<_DietPlanEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DietPlanEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.planTitle, planTitle) || other.planTitle == planTitle)&&(identical(other.planDescription, planDescription) || other.planDescription == planDescription)&&(identical(other.calories, calories) || other.calories == calories)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.users, users) || other.users == users)&&(identical(other.image, image) || other.image == image)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.category, category) || other.category == category)&&(identical(other.days, days) || other.days == days)&&const DeepCollectionEquality().equals(other.organizedMealPlans, _organizedMealPlans));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,planTitle,planDescription,calories,rating,users,image,const DeepCollectionEquality().hash(_tags),category,days,const DeepCollectionEquality().hash(_organizedMealPlans));
}

@override
String toString() {
    return 'DietPlanEntity(id: $id, planTitle: $planTitle, planDescription: $planDescription, calories: $calories, rating: $rating, users: $users, image: $image, tags: $tags, category: $category, days: $days, organizedMealPlans: $organizedMealPlans)';
}


}

/// @nodoc
abstract mixin class _$DietPlanEntityCopyWith<$Res> implements $DietPlanEntityCopyWith<$Res> {
  factory _$DietPlanEntityCopyWith(_DietPlanEntity value, $Res Function(_DietPlanEntity) _then) = __$DietPlanEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String planTitle, String planDescription, num calories, int rating, int users, String? image, List<String> tags, DietCategoryEntity category, int days, List<DailyMealBreakdownEntity> organizedMealPlans
});


@override $DietCategoryEntityCopyWith<$Res> get category;

}
/// @nodoc
class __$DietPlanEntityCopyWithImpl<$Res>
    implements _$DietPlanEntityCopyWith<$Res> {
  __$DietPlanEntityCopyWithImpl(this._self, this._then);

  final _DietPlanEntity _self;
  final $Res Function(_DietPlanEntity) _then;

/// Create a copy of DietPlanEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? planTitle = null,Object? planDescription = null,Object? calories = null,Object? rating = null,Object? users = null,Object? image = freezed,Object? tags = null,Object? category = null,Object? days = null,Object? organizedMealPlans = null,}) {
  return _then(_DietPlanEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,planTitle: null == planTitle ? _self.planTitle : planTitle // ignore: cast_nullable_to_non_nullable
as String,planDescription: null == planDescription ? _self.planDescription : planDescription // ignore: cast_nullable_to_non_nullable
as String,calories: null == calories ? _self.calories : calories // ignore: cast_nullable_to_non_nullable
as num,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as int,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as DietCategoryEntity,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,organizedMealPlans: null == organizedMealPlans ? _self._organizedMealPlans : organizedMealPlans // ignore: cast_nullable_to_non_nullable
as List<DailyMealBreakdownEntity>,
  ));
}

/// Create a copy of DietPlanEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DietCategoryEntityCopyWith<$Res> get category {
  
  return $DietCategoryEntityCopyWith<$Res>(_self.category, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}

// dart format on
