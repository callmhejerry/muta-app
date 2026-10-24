// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'daily_meal_breakdown_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DailyMealBreakdownEntity {

 String get dayLabel; String get id; int get dayNumber; DateTime? get date; List<MealEntity> get meals;
/// Create a copy of DailyMealBreakdownEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyMealBreakdownEntityCopyWith<DailyMealBreakdownEntity> get copyWith => _$DailyMealBreakdownEntityCopyWithImpl<DailyMealBreakdownEntity>(this as DailyMealBreakdownEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DailyMealBreakdownEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyMealBreakdownEntity&&(identical(other.dayLabel, _this.dayLabel) || other.dayLabel == _this.dayLabel)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.dayNumber, _this.dayNumber) || other.dayNumber == _this.dayNumber)&&(identical(other.date, _this.date) || other.date == _this.date)&&const DeepCollectionEquality().equals(other.meals, _this.meals));
}


@override
int get hashCode {
  final _this = this as DailyMealBreakdownEntity;
  return Object.hash(runtimeType,_this.dayLabel,_this.id,_this.dayNumber,_this.date,const DeepCollectionEquality().hash(_this.meals));
}

@override
String toString() {
  final _this = this as DailyMealBreakdownEntity;
  return 'DailyMealBreakdownEntity(dayLabel: ${_this.dayLabel}, id: ${_this.id}, dayNumber: ${_this.dayNumber}, date: ${_this.date}, meals: ${_this.meals})';
}


}

/// @nodoc
abstract mixin class $DailyMealBreakdownEntityCopyWith<$Res>  {
  factory $DailyMealBreakdownEntityCopyWith(DailyMealBreakdownEntity value, $Res Function(DailyMealBreakdownEntity) _then) = _$DailyMealBreakdownEntityCopyWithImpl;
@useResult
$Res call({
 String dayLabel, String id, int dayNumber, DateTime? date, List<MealEntity> meals
});




}
/// @nodoc
class _$DailyMealBreakdownEntityCopyWithImpl<$Res>
    implements $DailyMealBreakdownEntityCopyWith<$Res> {
  _$DailyMealBreakdownEntityCopyWithImpl(this._self, this._then);

  final DailyMealBreakdownEntity _self;
  final $Res Function(DailyMealBreakdownEntity) _then;

/// Create a copy of DailyMealBreakdownEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dayLabel = null,Object? id = null,Object? dayNumber = null,Object? date = freezed,Object? meals = null,}) {
  return _then(DailyMealBreakdownEntity(
dayLabel: null == dayLabel ? _self.dayLabel : dayLabel // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,meals: null == meals ? _self.meals : meals // ignore: cast_nullable_to_non_nullable
as List<MealEntity>,
  ));
}

}


/// Adds pattern-matching-related methods to [DailyMealBreakdownEntity].
extension DailyMealBreakdownEntityPatterns on DailyMealBreakdownEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyMealBreakdownEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyMealBreakdownEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyMealBreakdownEntity value)  $default,){
final _that = this;
switch (_that) {
case _DailyMealBreakdownEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyMealBreakdownEntity value)?  $default,){
final _that = this;
switch (_that) {
case _DailyMealBreakdownEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String dayLabel,  String id,  int dayNumber,  DateTime? date,  List<MealEntity> meals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyMealBreakdownEntity() when $default != null:
return $default(_that.dayLabel,_that.id,_that.dayNumber,_that.date,_that.meals);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String dayLabel,  String id,  int dayNumber,  DateTime? date,  List<MealEntity> meals)  $default,) {final _that = this;
switch (_that) {
case _DailyMealBreakdownEntity():
return $default(_that.dayLabel,_that.id,_that.dayNumber,_that.date,_that.meals);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String dayLabel,  String id,  int dayNumber,  DateTime? date,  List<MealEntity> meals)?  $default,) {final _that = this;
switch (_that) {
case _DailyMealBreakdownEntity() when $default != null:
return $default(_that.dayLabel,_that.id,_that.dayNumber,_that.date,_that.meals);case _:
  return null;

}
}

}

/// @nodoc


class _DailyMealBreakdownEntity extends DailyMealBreakdownEntity {
  const _DailyMealBreakdownEntity({required this.dayLabel, required this.id, required this.dayNumber, required this.date, required  List<MealEntity> meals}): _meals = meals,super._();
  

@override final  String dayLabel;
@override final  String id;
@override final  int dayNumber;
@override final  DateTime? date;
 final  List<MealEntity> _meals;
@override List<MealEntity> get meals {
  if (_meals is EqualUnmodifiableListView) return _meals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_meals);
}


/// Create a copy of DailyMealBreakdownEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyMealBreakdownEntityCopyWith<_DailyMealBreakdownEntity> get copyWith => __$DailyMealBreakdownEntityCopyWithImpl<_DailyMealBreakdownEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyMealBreakdownEntity&&(identical(other.dayLabel, dayLabel) || other.dayLabel == dayLabel)&&(identical(other.id, id) || other.id == id)&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.date, date) || other.date == date)&&const DeepCollectionEquality().equals(other.meals, _meals));
}


@override
int get hashCode {
    return Object.hash(runtimeType,dayLabel,id,dayNumber,date,const DeepCollectionEquality().hash(_meals));
}

@override
String toString() {
    return 'DailyMealBreakdownEntity(dayLabel: $dayLabel, id: $id, dayNumber: $dayNumber, date: $date, meals: $meals)';
}


}

/// @nodoc
abstract mixin class _$DailyMealBreakdownEntityCopyWith<$Res> implements $DailyMealBreakdownEntityCopyWith<$Res> {
  factory _$DailyMealBreakdownEntityCopyWith(_DailyMealBreakdownEntity value, $Res Function(_DailyMealBreakdownEntity) _then) = __$DailyMealBreakdownEntityCopyWithImpl;
@override @useResult
$Res call({
 String dayLabel, String id, int dayNumber, DateTime? date, List<MealEntity> meals
});




}
/// @nodoc
class __$DailyMealBreakdownEntityCopyWithImpl<$Res>
    implements _$DailyMealBreakdownEntityCopyWith<$Res> {
  __$DailyMealBreakdownEntityCopyWithImpl(this._self, this._then);

  final _DailyMealBreakdownEntity _self;
  final $Res Function(_DailyMealBreakdownEntity) _then;

/// Create a copy of DailyMealBreakdownEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayLabel = null,Object? id = null,Object? dayNumber = null,Object? date = freezed,Object? meals = null,}) {
  return _then(_DailyMealBreakdownEntity(
dayLabel: null == dayLabel ? _self.dayLabel : dayLabel // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,meals: null == meals ? _self._meals : meals // ignore: cast_nullable_to_non_nullable
as List<MealEntity>,
  ));
}


}

/// @nodoc
mixin _$MealEntity {

 String get id; String get title; MealType get mealType; num get carbs; num get protein; num get fats; num get calories; TimeOfDay get recommendedTime; TimeOfDay get missedBy; MealPlanStatus get status;
/// Create a copy of MealEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MealEntityCopyWith<MealEntity> get copyWith => _$MealEntityCopyWithImpl<MealEntity>(this as MealEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MealEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MealEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.mealType, _this.mealType) || other.mealType == _this.mealType)&&(identical(other.carbs, _this.carbs) || other.carbs == _this.carbs)&&(identical(other.protein, _this.protein) || other.protein == _this.protein)&&(identical(other.fats, _this.fats) || other.fats == _this.fats)&&(identical(other.calories, _this.calories) || other.calories == _this.calories)&&(identical(other.recommendedTime, _this.recommendedTime) || other.recommendedTime == _this.recommendedTime)&&(identical(other.missedBy, _this.missedBy) || other.missedBy == _this.missedBy)&&(identical(other.status, _this.status) || other.status == _this.status));
}


@override
int get hashCode {
  final _this = this as MealEntity;
  return Object.hash(runtimeType,_this.id,_this.title,_this.mealType,_this.carbs,_this.protein,_this.fats,_this.calories,_this.recommendedTime,_this.missedBy,_this.status);
}

@override
String toString() {
  final _this = this as MealEntity;
  return 'MealEntity(id: ${_this.id}, title: ${_this.title}, mealType: ${_this.mealType}, carbs: ${_this.carbs}, protein: ${_this.protein}, fats: ${_this.fats}, calories: ${_this.calories}, recommendedTime: ${_this.recommendedTime}, missedBy: ${_this.missedBy}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $MealEntityCopyWith<$Res>  {
  factory $MealEntityCopyWith(MealEntity value, $Res Function(MealEntity) _then) = _$MealEntityCopyWithImpl;
@useResult
$Res call({
 String id, String title, MealType mealType, num carbs, num protein, num fats, num calories, TimeOfDay recommendedTime, TimeOfDay missedBy, MealPlanStatus status
});




}
/// @nodoc
class _$MealEntityCopyWithImpl<$Res>
    implements $MealEntityCopyWith<$Res> {
  _$MealEntityCopyWithImpl(this._self, this._then);

  final MealEntity _self;
  final $Res Function(MealEntity) _then;

/// Create a copy of MealEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? mealType = null,Object? carbs = null,Object? protein = null,Object? fats = null,Object? calories = null,Object? recommendedTime = null,Object? missedBy = null,Object? status = null,}) {
  return _then(MealEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,mealType: null == mealType ? _self.mealType : mealType // ignore: cast_nullable_to_non_nullable
as MealType,carbs: null == carbs ? _self.carbs : carbs // ignore: cast_nullable_to_non_nullable
as num,protein: null == protein ? _self.protein : protein // ignore: cast_nullable_to_non_nullable
as num,fats: null == fats ? _self.fats : fats // ignore: cast_nullable_to_non_nullable
as num,calories: null == calories ? _self.calories : calories // ignore: cast_nullable_to_non_nullable
as num,recommendedTime: null == recommendedTime ? _self.recommendedTime : recommendedTime // ignore: cast_nullable_to_non_nullable
as TimeOfDay,missedBy: null == missedBy ? _self.missedBy : missedBy // ignore: cast_nullable_to_non_nullable
as TimeOfDay,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MealPlanStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [MealEntity].
extension MealEntityPatterns on MealEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MealEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MealEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MealEntity value)  $default,){
final _that = this;
switch (_that) {
case _MealEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MealEntity value)?  $default,){
final _that = this;
switch (_that) {
case _MealEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  MealType mealType,  num carbs,  num protein,  num fats,  num calories,  TimeOfDay recommendedTime,  TimeOfDay missedBy,  MealPlanStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MealEntity() when $default != null:
return $default(_that.id,_that.title,_that.mealType,_that.carbs,_that.protein,_that.fats,_that.calories,_that.recommendedTime,_that.missedBy,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  MealType mealType,  num carbs,  num protein,  num fats,  num calories,  TimeOfDay recommendedTime,  TimeOfDay missedBy,  MealPlanStatus status)  $default,) {final _that = this;
switch (_that) {
case _MealEntity():
return $default(_that.id,_that.title,_that.mealType,_that.carbs,_that.protein,_that.fats,_that.calories,_that.recommendedTime,_that.missedBy,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  MealType mealType,  num carbs,  num protein,  num fats,  num calories,  TimeOfDay recommendedTime,  TimeOfDay missedBy,  MealPlanStatus status)?  $default,) {final _that = this;
switch (_that) {
case _MealEntity() when $default != null:
return $default(_that.id,_that.title,_that.mealType,_that.carbs,_that.protein,_that.fats,_that.calories,_that.recommendedTime,_that.missedBy,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _MealEntity extends MealEntity {
  const _MealEntity({required this.id, required this.title, required this.mealType, required this.carbs, required this.protein, required this.fats, required this.calories, required this.recommendedTime, required this.missedBy, required this.status}): super._();
  

@override final  String id;
@override final  String title;
@override final  MealType mealType;
@override final  num carbs;
@override final  num protein;
@override final  num fats;
@override final  num calories;
@override final  TimeOfDay recommendedTime;
@override final  TimeOfDay missedBy;
@override final  MealPlanStatus status;

/// Create a copy of MealEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MealEntityCopyWith<_MealEntity> get copyWith => __$MealEntityCopyWithImpl<_MealEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MealEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.mealType, mealType) || other.mealType == mealType)&&(identical(other.carbs, carbs) || other.carbs == carbs)&&(identical(other.protein, protein) || other.protein == protein)&&(identical(other.fats, fats) || other.fats == fats)&&(identical(other.calories, calories) || other.calories == calories)&&(identical(other.recommendedTime, recommendedTime) || other.recommendedTime == recommendedTime)&&(identical(other.missedBy, missedBy) || other.missedBy == missedBy)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,mealType,carbs,protein,fats,calories,recommendedTime,missedBy,status);
}

@override
String toString() {
    return 'MealEntity(id: $id, title: $title, mealType: $mealType, carbs: $carbs, protein: $protein, fats: $fats, calories: $calories, recommendedTime: $recommendedTime, missedBy: $missedBy, status: $status)';
}


}

/// @nodoc
abstract mixin class _$MealEntityCopyWith<$Res> implements $MealEntityCopyWith<$Res> {
  factory _$MealEntityCopyWith(_MealEntity value, $Res Function(_MealEntity) _then) = __$MealEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, MealType mealType, num carbs, num protein, num fats, num calories, TimeOfDay recommendedTime, TimeOfDay missedBy, MealPlanStatus status
});




}
/// @nodoc
class __$MealEntityCopyWithImpl<$Res>
    implements _$MealEntityCopyWith<$Res> {
  __$MealEntityCopyWithImpl(this._self, this._then);

  final _MealEntity _self;
  final $Res Function(_MealEntity) _then;

/// Create a copy of MealEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? mealType = null,Object? carbs = null,Object? protein = null,Object? fats = null,Object? calories = null,Object? recommendedTime = null,Object? missedBy = null,Object? status = null,}) {
  return _then(_MealEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,mealType: null == mealType ? _self.mealType : mealType // ignore: cast_nullable_to_non_nullable
as MealType,carbs: null == carbs ? _self.carbs : carbs // ignore: cast_nullable_to_non_nullable
as num,protein: null == protein ? _self.protein : protein // ignore: cast_nullable_to_non_nullable
as num,fats: null == fats ? _self.fats : fats // ignore: cast_nullable_to_non_nullable
as num,calories: null == calories ? _self.calories : calories // ignore: cast_nullable_to_non_nullable
as num,recommendedTime: null == recommendedTime ? _self.recommendedTime : recommendedTime // ignore: cast_nullable_to_non_nullable
as TimeOfDay,missedBy: null == missedBy ? _self.missedBy : missedBy // ignore: cast_nullable_to_non_nullable
as TimeOfDay,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MealPlanStatus,
  ));
}


}

// dart format on
