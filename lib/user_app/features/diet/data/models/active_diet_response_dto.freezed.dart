// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'active_diet_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActiveDietResponseDto {

@JsonKey(name: '_id') String get id;@JsonKey(defaultValue: 0) int get progress;@JsonKey(defaultValue: '') String get status;@JsonKey(name: 'dailyMealBreakdown', defaultValue: []) List<DailyMealBreakdownDto> get dailyMealBreakdownDto;@JsonKey(name: 'dietId') DietResponseDto get dietPlanEntity; DateTime get startDate; DateTime get endDate;@JsonKey(defaultValue: 0) int get daysCompleted;@JsonKey(name: 'usersOnDietCount', defaultValue: 0) int get totalUsers;@JsonKey(name: 'numberOfRatings', defaultValue: 0) int get totalRating;
/// Create a copy of ActiveDietResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActiveDietResponseDtoCopyWith<ActiveDietResponseDto> get copyWith => _$ActiveDietResponseDtoCopyWithImpl<ActiveDietResponseDto>(this as ActiveDietResponseDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ActiveDietResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActiveDietResponseDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.progress, _this.progress) || other.progress == _this.progress)&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.dailyMealBreakdownDto, _this.dailyMealBreakdownDto)&&(identical(other.dietPlanEntity, _this.dietPlanEntity) || other.dietPlanEntity == _this.dietPlanEntity)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.daysCompleted, _this.daysCompleted) || other.daysCompleted == _this.daysCompleted)&&(identical(other.totalUsers, _this.totalUsers) || other.totalUsers == _this.totalUsers)&&(identical(other.totalRating, _this.totalRating) || other.totalRating == _this.totalRating));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ActiveDietResponseDto;
  return Object.hash(runtimeType,_this.id,_this.progress,_this.status,const DeepCollectionEquality().hash(_this.dailyMealBreakdownDto),_this.dietPlanEntity,_this.startDate,_this.endDate,_this.daysCompleted,_this.totalUsers,_this.totalRating);
}

@override
String toString() {
  final _this = this as ActiveDietResponseDto;
  return 'ActiveDietResponseDto(id: ${_this.id}, progress: ${_this.progress}, status: ${_this.status}, dailyMealBreakdownDto: ${_this.dailyMealBreakdownDto}, dietPlanEntity: ${_this.dietPlanEntity}, startDate: ${_this.startDate}, endDate: ${_this.endDate}, daysCompleted: ${_this.daysCompleted}, totalUsers: ${_this.totalUsers}, totalRating: ${_this.totalRating})';
}


}

/// @nodoc
abstract mixin class $ActiveDietResponseDtoCopyWith<$Res>  {
  factory $ActiveDietResponseDtoCopyWith(ActiveDietResponseDto value, $Res Function(ActiveDietResponseDto) _then) = _$ActiveDietResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '_id') String id,@JsonKey(defaultValue: 0) int progress,@JsonKey(defaultValue: '') String status,@JsonKey(name: 'dailyMealBreakdown', defaultValue: []) List<DailyMealBreakdownDto> dailyMealBreakdownDto,@JsonKey(name: 'dietId') DietResponseDto dietPlanEntity, DateTime startDate, DateTime endDate,@JsonKey(defaultValue: 0) int daysCompleted,@JsonKey(name: 'usersOnDietCount', defaultValue: 0) int totalUsers,@JsonKey(name: 'numberOfRatings', defaultValue: 0) int totalRating
});


$DietResponseDtoCopyWith<$Res> get dietPlanEntity;

}
/// @nodoc
class _$ActiveDietResponseDtoCopyWithImpl<$Res>
    implements $ActiveDietResponseDtoCopyWith<$Res> {
  _$ActiveDietResponseDtoCopyWithImpl(this._self, this._then);

  final ActiveDietResponseDto _self;
  final $Res Function(ActiveDietResponseDto) _then;

/// Create a copy of ActiveDietResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? progress = null,Object? status = null,Object? dailyMealBreakdownDto = null,Object? dietPlanEntity = null,Object? startDate = null,Object? endDate = null,Object? daysCompleted = null,Object? totalUsers = null,Object? totalRating = null,}) {
  return _then(ActiveDietResponseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,dailyMealBreakdownDto: null == dailyMealBreakdownDto ? _self.dailyMealBreakdownDto : dailyMealBreakdownDto // ignore: cast_nullable_to_non_nullable
as List<DailyMealBreakdownDto>,dietPlanEntity: null == dietPlanEntity ? _self.dietPlanEntity : dietPlanEntity // ignore: cast_nullable_to_non_nullable
as DietResponseDto,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,daysCompleted: null == daysCompleted ? _self.daysCompleted : daysCompleted // ignore: cast_nullable_to_non_nullable
as int,totalUsers: null == totalUsers ? _self.totalUsers : totalUsers // ignore: cast_nullable_to_non_nullable
as int,totalRating: null == totalRating ? _self.totalRating : totalRating // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of ActiveDietResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DietResponseDtoCopyWith<$Res> get dietPlanEntity {
  
  return $DietResponseDtoCopyWith<$Res>(_self.dietPlanEntity, (value) {
    return _then(_self.copyWith(dietPlanEntity: value));
  });
}
}


/// Adds pattern-matching-related methods to [ActiveDietResponseDto].
extension ActiveDietResponseDtoPatterns on ActiveDietResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActiveDietResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActiveDietResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActiveDietResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _ActiveDietResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActiveDietResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ActiveDietResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id, @JsonKey(defaultValue: 0)  int progress, @JsonKey(defaultValue: '')  String status, @JsonKey(name: 'dailyMealBreakdown', defaultValue: [])  List<DailyMealBreakdownDto> dailyMealBreakdownDto, @JsonKey(name: 'dietId')  DietResponseDto dietPlanEntity,  DateTime startDate,  DateTime endDate, @JsonKey(defaultValue: 0)  int daysCompleted, @JsonKey(name: 'usersOnDietCount', defaultValue: 0)  int totalUsers, @JsonKey(name: 'numberOfRatings', defaultValue: 0)  int totalRating)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActiveDietResponseDto() when $default != null:
return $default(_that.id,_that.progress,_that.status,_that.dailyMealBreakdownDto,_that.dietPlanEntity,_that.startDate,_that.endDate,_that.daysCompleted,_that.totalUsers,_that.totalRating);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id, @JsonKey(defaultValue: 0)  int progress, @JsonKey(defaultValue: '')  String status, @JsonKey(name: 'dailyMealBreakdown', defaultValue: [])  List<DailyMealBreakdownDto> dailyMealBreakdownDto, @JsonKey(name: 'dietId')  DietResponseDto dietPlanEntity,  DateTime startDate,  DateTime endDate, @JsonKey(defaultValue: 0)  int daysCompleted, @JsonKey(name: 'usersOnDietCount', defaultValue: 0)  int totalUsers, @JsonKey(name: 'numberOfRatings', defaultValue: 0)  int totalRating)  $default,) {final _that = this;
switch (_that) {
case _ActiveDietResponseDto():
return $default(_that.id,_that.progress,_that.status,_that.dailyMealBreakdownDto,_that.dietPlanEntity,_that.startDate,_that.endDate,_that.daysCompleted,_that.totalUsers,_that.totalRating);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '_id')  String id, @JsonKey(defaultValue: 0)  int progress, @JsonKey(defaultValue: '')  String status, @JsonKey(name: 'dailyMealBreakdown', defaultValue: [])  List<DailyMealBreakdownDto> dailyMealBreakdownDto, @JsonKey(name: 'dietId')  DietResponseDto dietPlanEntity,  DateTime startDate,  DateTime endDate, @JsonKey(defaultValue: 0)  int daysCompleted, @JsonKey(name: 'usersOnDietCount', defaultValue: 0)  int totalUsers, @JsonKey(name: 'numberOfRatings', defaultValue: 0)  int totalRating)?  $default,) {final _that = this;
switch (_that) {
case _ActiveDietResponseDto() when $default != null:
return $default(_that.id,_that.progress,_that.status,_that.dailyMealBreakdownDto,_that.dietPlanEntity,_that.startDate,_that.endDate,_that.daysCompleted,_that.totalUsers,_that.totalRating);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _ActiveDietResponseDto extends ActiveDietResponseDto {
  const _ActiveDietResponseDto({@JsonKey(name: '_id') required this.id, @JsonKey(defaultValue: 0) required this.progress, @JsonKey(defaultValue: '') required this.status, @JsonKey(name: 'dailyMealBreakdown', defaultValue: []) required  List<DailyMealBreakdownDto> dailyMealBreakdownDto, @JsonKey(name: 'dietId') required this.dietPlanEntity, required this.startDate, required this.endDate, @JsonKey(defaultValue: 0) required this.daysCompleted, @JsonKey(name: 'usersOnDietCount', defaultValue: 0) required this.totalUsers, @JsonKey(name: 'numberOfRatings', defaultValue: 0) required this.totalRating}): _dailyMealBreakdownDto = dailyMealBreakdownDto,super._();
  factory _ActiveDietResponseDto.fromJson(Map<String, dynamic> json) => _$ActiveDietResponseDtoFromJson(json);

@override@JsonKey(name: '_id') final  String id;
@override@JsonKey(defaultValue: 0) final  int progress;
@override@JsonKey(defaultValue: '') final  String status;
 final  List<DailyMealBreakdownDto> _dailyMealBreakdownDto;
@override@JsonKey(name: 'dailyMealBreakdown', defaultValue: []) List<DailyMealBreakdownDto> get dailyMealBreakdownDto {
  if (_dailyMealBreakdownDto is EqualUnmodifiableListView) return _dailyMealBreakdownDto;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dailyMealBreakdownDto);
}

@override@JsonKey(name: 'dietId') final  DietResponseDto dietPlanEntity;
@override final  DateTime startDate;
@override final  DateTime endDate;
@override@JsonKey(defaultValue: 0) final  int daysCompleted;
@override@JsonKey(name: 'usersOnDietCount', defaultValue: 0) final  int totalUsers;
@override@JsonKey(name: 'numberOfRatings', defaultValue: 0) final  int totalRating;

/// Create a copy of ActiveDietResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActiveDietResponseDtoCopyWith<_ActiveDietResponseDto> get copyWith => __$ActiveDietResponseDtoCopyWithImpl<_ActiveDietResponseDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActiveDietResponseDto&&(identical(other.id, id) || other.id == id)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.dailyMealBreakdownDto, _dailyMealBreakdownDto)&&(identical(other.dietPlanEntity, dietPlanEntity) || other.dietPlanEntity == dietPlanEntity)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.daysCompleted, daysCompleted) || other.daysCompleted == daysCompleted)&&(identical(other.totalUsers, totalUsers) || other.totalUsers == totalUsers)&&(identical(other.totalRating, totalRating) || other.totalRating == totalRating));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,progress,status,const DeepCollectionEquality().hash(_dailyMealBreakdownDto),dietPlanEntity,startDate,endDate,daysCompleted,totalUsers,totalRating);
}

@override
String toString() {
    return 'ActiveDietResponseDto(id: $id, progress: $progress, status: $status, dailyMealBreakdownDto: $dailyMealBreakdownDto, dietPlanEntity: $dietPlanEntity, startDate: $startDate, endDate: $endDate, daysCompleted: $daysCompleted, totalUsers: $totalUsers, totalRating: $totalRating)';
}


}

/// @nodoc
abstract mixin class _$ActiveDietResponseDtoCopyWith<$Res> implements $ActiveDietResponseDtoCopyWith<$Res> {
  factory _$ActiveDietResponseDtoCopyWith(_ActiveDietResponseDto value, $Res Function(_ActiveDietResponseDto) _then) = __$ActiveDietResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '_id') String id,@JsonKey(defaultValue: 0) int progress,@JsonKey(defaultValue: '') String status,@JsonKey(name: 'dailyMealBreakdown', defaultValue: []) List<DailyMealBreakdownDto> dailyMealBreakdownDto,@JsonKey(name: 'dietId') DietResponseDto dietPlanEntity, DateTime startDate, DateTime endDate,@JsonKey(defaultValue: 0) int daysCompleted,@JsonKey(name: 'usersOnDietCount', defaultValue: 0) int totalUsers,@JsonKey(name: 'numberOfRatings', defaultValue: 0) int totalRating
});


@override $DietResponseDtoCopyWith<$Res> get dietPlanEntity;

}
/// @nodoc
class __$ActiveDietResponseDtoCopyWithImpl<$Res>
    implements _$ActiveDietResponseDtoCopyWith<$Res> {
  __$ActiveDietResponseDtoCopyWithImpl(this._self, this._then);

  final _ActiveDietResponseDto _self;
  final $Res Function(_ActiveDietResponseDto) _then;

/// Create a copy of ActiveDietResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? progress = null,Object? status = null,Object? dailyMealBreakdownDto = null,Object? dietPlanEntity = null,Object? startDate = null,Object? endDate = null,Object? daysCompleted = null,Object? totalUsers = null,Object? totalRating = null,}) {
  return _then(_ActiveDietResponseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,dailyMealBreakdownDto: null == dailyMealBreakdownDto ? _self._dailyMealBreakdownDto : dailyMealBreakdownDto // ignore: cast_nullable_to_non_nullable
as List<DailyMealBreakdownDto>,dietPlanEntity: null == dietPlanEntity ? _self.dietPlanEntity : dietPlanEntity // ignore: cast_nullable_to_non_nullable
as DietResponseDto,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,daysCompleted: null == daysCompleted ? _self.daysCompleted : daysCompleted // ignore: cast_nullable_to_non_nullable
as int,totalUsers: null == totalUsers ? _self.totalUsers : totalUsers // ignore: cast_nullable_to_non_nullable
as int,totalRating: null == totalRating ? _self.totalRating : totalRating // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of ActiveDietResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DietResponseDtoCopyWith<$Res> get dietPlanEntity {
  
  return $DietResponseDtoCopyWith<$Res>(_self.dietPlanEntity, (value) {
    return _then(_self.copyWith(dietPlanEntity: value));
  });
}
}

// dart format on
