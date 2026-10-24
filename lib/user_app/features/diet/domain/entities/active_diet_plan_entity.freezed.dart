// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'active_diet_plan_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ActiveDietPlanEntity {

 DietPlanEntity get dietPlan; String get status; List<DailyMealBreakdownEntity> get mealPlans; int get daysCompleted; DateTime get startTime; DateTime get endTime; int get totalUsers; int get totalRating;
/// Create a copy of ActiveDietPlanEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActiveDietPlanEntityCopyWith<ActiveDietPlanEntity> get copyWith => _$ActiveDietPlanEntityCopyWithImpl<ActiveDietPlanEntity>(this as ActiveDietPlanEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ActiveDietPlanEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActiveDietPlanEntity&&(identical(other.dietPlan, _this.dietPlan) || other.dietPlan == _this.dietPlan)&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.mealPlans, _this.mealPlans)&&(identical(other.daysCompleted, _this.daysCompleted) || other.daysCompleted == _this.daysCompleted)&&(identical(other.startTime, _this.startTime) || other.startTime == _this.startTime)&&(identical(other.endTime, _this.endTime) || other.endTime == _this.endTime)&&(identical(other.totalUsers, _this.totalUsers) || other.totalUsers == _this.totalUsers)&&(identical(other.totalRating, _this.totalRating) || other.totalRating == _this.totalRating));
}


@override
int get hashCode {
  final _this = this as ActiveDietPlanEntity;
  return Object.hash(runtimeType,_this.dietPlan,_this.status,const DeepCollectionEquality().hash(_this.mealPlans),_this.daysCompleted,_this.startTime,_this.endTime,_this.totalUsers,_this.totalRating);
}

@override
String toString() {
  final _this = this as ActiveDietPlanEntity;
  return 'ActiveDietPlanEntity(dietPlan: ${_this.dietPlan}, status: ${_this.status}, mealPlans: ${_this.mealPlans}, daysCompleted: ${_this.daysCompleted}, startTime: ${_this.startTime}, endTime: ${_this.endTime}, totalUsers: ${_this.totalUsers}, totalRating: ${_this.totalRating})';
}


}

/// @nodoc
abstract mixin class $ActiveDietPlanEntityCopyWith<$Res>  {
  factory $ActiveDietPlanEntityCopyWith(ActiveDietPlanEntity value, $Res Function(ActiveDietPlanEntity) _then) = _$ActiveDietPlanEntityCopyWithImpl;
@useResult
$Res call({
 DietPlanEntity dietPlan, String status, List<DailyMealBreakdownEntity> mealPlans, int daysCompleted, DateTime startTime, DateTime endTime, int totalUsers, int totalRating
});


$DietPlanEntityCopyWith<$Res> get dietPlan;

}
/// @nodoc
class _$ActiveDietPlanEntityCopyWithImpl<$Res>
    implements $ActiveDietPlanEntityCopyWith<$Res> {
  _$ActiveDietPlanEntityCopyWithImpl(this._self, this._then);

  final ActiveDietPlanEntity _self;
  final $Res Function(ActiveDietPlanEntity) _then;

/// Create a copy of ActiveDietPlanEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dietPlan = null,Object? status = null,Object? mealPlans = null,Object? daysCompleted = null,Object? startTime = null,Object? endTime = null,Object? totalUsers = null,Object? totalRating = null,}) {
  return _then(ActiveDietPlanEntity(
dietPlan: null == dietPlan ? _self.dietPlan : dietPlan // ignore: cast_nullable_to_non_nullable
as DietPlanEntity,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,mealPlans: null == mealPlans ? _self.mealPlans : mealPlans // ignore: cast_nullable_to_non_nullable
as List<DailyMealBreakdownEntity>,daysCompleted: null == daysCompleted ? _self.daysCompleted : daysCompleted // ignore: cast_nullable_to_non_nullable
as int,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime,totalUsers: null == totalUsers ? _self.totalUsers : totalUsers // ignore: cast_nullable_to_non_nullable
as int,totalRating: null == totalRating ? _self.totalRating : totalRating // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of ActiveDietPlanEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DietPlanEntityCopyWith<$Res> get dietPlan {
  
  return $DietPlanEntityCopyWith<$Res>(_self.dietPlan, (value) {
    return _then(_self.copyWith(dietPlan: value));
  });
}
}


/// Adds pattern-matching-related methods to [ActiveDietPlanEntity].
extension ActiveDietPlanEntityPatterns on ActiveDietPlanEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActiveDietPlanEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActiveDietPlanEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActiveDietPlanEntity value)  $default,){
final _that = this;
switch (_that) {
case _ActiveDietPlanEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActiveDietPlanEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ActiveDietPlanEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DietPlanEntity dietPlan,  String status,  List<DailyMealBreakdownEntity> mealPlans,  int daysCompleted,  DateTime startTime,  DateTime endTime,  int totalUsers,  int totalRating)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActiveDietPlanEntity() when $default != null:
return $default(_that.dietPlan,_that.status,_that.mealPlans,_that.daysCompleted,_that.startTime,_that.endTime,_that.totalUsers,_that.totalRating);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DietPlanEntity dietPlan,  String status,  List<DailyMealBreakdownEntity> mealPlans,  int daysCompleted,  DateTime startTime,  DateTime endTime,  int totalUsers,  int totalRating)  $default,) {final _that = this;
switch (_that) {
case _ActiveDietPlanEntity():
return $default(_that.dietPlan,_that.status,_that.mealPlans,_that.daysCompleted,_that.startTime,_that.endTime,_that.totalUsers,_that.totalRating);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DietPlanEntity dietPlan,  String status,  List<DailyMealBreakdownEntity> mealPlans,  int daysCompleted,  DateTime startTime,  DateTime endTime,  int totalUsers,  int totalRating)?  $default,) {final _that = this;
switch (_that) {
case _ActiveDietPlanEntity() when $default != null:
return $default(_that.dietPlan,_that.status,_that.mealPlans,_that.daysCompleted,_that.startTime,_that.endTime,_that.totalUsers,_that.totalRating);case _:
  return null;

}
}

}

/// @nodoc


class _ActiveDietPlanEntity implements ActiveDietPlanEntity {
  const _ActiveDietPlanEntity({required this.dietPlan, required this.status, required  List<DailyMealBreakdownEntity> mealPlans, required this.daysCompleted, required this.startTime, required this.endTime, required this.totalUsers, required this.totalRating}): _mealPlans = mealPlans;
  

@override final  DietPlanEntity dietPlan;
@override final  String status;
 final  List<DailyMealBreakdownEntity> _mealPlans;
@override List<DailyMealBreakdownEntity> get mealPlans {
  if (_mealPlans is EqualUnmodifiableListView) return _mealPlans;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mealPlans);
}

@override final  int daysCompleted;
@override final  DateTime startTime;
@override final  DateTime endTime;
@override final  int totalUsers;
@override final  int totalRating;

/// Create a copy of ActiveDietPlanEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActiveDietPlanEntityCopyWith<_ActiveDietPlanEntity> get copyWith => __$ActiveDietPlanEntityCopyWithImpl<_ActiveDietPlanEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActiveDietPlanEntity&&(identical(other.dietPlan, dietPlan) || other.dietPlan == dietPlan)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.mealPlans, _mealPlans)&&(identical(other.daysCompleted, daysCompleted) || other.daysCompleted == daysCompleted)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.totalUsers, totalUsers) || other.totalUsers == totalUsers)&&(identical(other.totalRating, totalRating) || other.totalRating == totalRating));
}


@override
int get hashCode {
    return Object.hash(runtimeType,dietPlan,status,const DeepCollectionEquality().hash(_mealPlans),daysCompleted,startTime,endTime,totalUsers,totalRating);
}

@override
String toString() {
    return 'ActiveDietPlanEntity(dietPlan: $dietPlan, status: $status, mealPlans: $mealPlans, daysCompleted: $daysCompleted, startTime: $startTime, endTime: $endTime, totalUsers: $totalUsers, totalRating: $totalRating)';
}


}

/// @nodoc
abstract mixin class _$ActiveDietPlanEntityCopyWith<$Res> implements $ActiveDietPlanEntityCopyWith<$Res> {
  factory _$ActiveDietPlanEntityCopyWith(_ActiveDietPlanEntity value, $Res Function(_ActiveDietPlanEntity) _then) = __$ActiveDietPlanEntityCopyWithImpl;
@override @useResult
$Res call({
 DietPlanEntity dietPlan, String status, List<DailyMealBreakdownEntity> mealPlans, int daysCompleted, DateTime startTime, DateTime endTime, int totalUsers, int totalRating
});


@override $DietPlanEntityCopyWith<$Res> get dietPlan;

}
/// @nodoc
class __$ActiveDietPlanEntityCopyWithImpl<$Res>
    implements _$ActiveDietPlanEntityCopyWith<$Res> {
  __$ActiveDietPlanEntityCopyWithImpl(this._self, this._then);

  final _ActiveDietPlanEntity _self;
  final $Res Function(_ActiveDietPlanEntity) _then;

/// Create a copy of ActiveDietPlanEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dietPlan = null,Object? status = null,Object? mealPlans = null,Object? daysCompleted = null,Object? startTime = null,Object? endTime = null,Object? totalUsers = null,Object? totalRating = null,}) {
  return _then(_ActiveDietPlanEntity(
dietPlan: null == dietPlan ? _self.dietPlan : dietPlan // ignore: cast_nullable_to_non_nullable
as DietPlanEntity,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,mealPlans: null == mealPlans ? _self._mealPlans : mealPlans // ignore: cast_nullable_to_non_nullable
as List<DailyMealBreakdownEntity>,daysCompleted: null == daysCompleted ? _self.daysCompleted : daysCompleted // ignore: cast_nullable_to_non_nullable
as int,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime,totalUsers: null == totalUsers ? _self.totalUsers : totalUsers // ignore: cast_nullable_to_non_nullable
as int,totalRating: null == totalRating ? _self.totalRating : totalRating // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of ActiveDietPlanEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DietPlanEntityCopyWith<$Res> get dietPlan {
  
  return $DietPlanEntityCopyWith<$Res>(_self.dietPlan, (value) {
    return _then(_self.copyWith(dietPlan: value));
  });
}
}

// dart format on
