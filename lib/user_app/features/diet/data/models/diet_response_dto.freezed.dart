// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'diet_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DietResponseDto {

@JsonKey(name: '_id', defaultValue: '') String get id;@JsonKey(defaultValue: '') String get title;@JsonKey(defaultValue: '') String get description; ImageDto? get image;@JsonKey(defaultValue: 0) int get calories;@JsonKey(name: 'durationInDays', defaultValue: 0) int get duration;@JsonKey(fromJson: DietResponseDto._categoryFromJson) DietCategoryResponseDto get category;@JsonKey(name: 'tags', defaultValue: []) List<String> get tags;@JsonKey(name: 'dietRounds', defaultValue: []) List<DailyMealBreakdownDto> get dailyMealBreakdown;@JsonKey(name: 'totalRatings', defaultValue: 0) dynamic get totalRatings;@JsonKey(name: 'numberOfUsers', defaultValue: 0) dynamic get totalUsers;@JsonKey(name: '__v') dynamic get v;
/// Create a copy of DietResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DietResponseDtoCopyWith<DietResponseDto> get copyWith => _$DietResponseDtoCopyWithImpl<DietResponseDto>(this as DietResponseDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DietResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DietResponseDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.calories, _this.calories) || other.calories == _this.calories)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.category, _this.category) || other.category == _this.category)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&const DeepCollectionEquality().equals(other.dailyMealBreakdown, _this.dailyMealBreakdown)&&const DeepCollectionEquality().equals(other.totalRatings, _this.totalRatings)&&const DeepCollectionEquality().equals(other.totalUsers, _this.totalUsers)&&const DeepCollectionEquality().equals(other.v, _this.v));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DietResponseDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.description,_this.image,_this.calories,_this.duration,_this.category,const DeepCollectionEquality().hash(_this.tags),const DeepCollectionEquality().hash(_this.dailyMealBreakdown),const DeepCollectionEquality().hash(_this.totalRatings),const DeepCollectionEquality().hash(_this.totalUsers),const DeepCollectionEquality().hash(_this.v));
}

@override
String toString() {
  final _this = this as DietResponseDto;
  return 'DietResponseDto(id: ${_this.id}, title: ${_this.title}, description: ${_this.description}, image: ${_this.image}, calories: ${_this.calories}, duration: ${_this.duration}, category: ${_this.category}, tags: ${_this.tags}, dailyMealBreakdown: ${_this.dailyMealBreakdown}, totalRatings: ${_this.totalRatings}, totalUsers: ${_this.totalUsers}, v: ${_this.v})';
}


}

/// @nodoc
abstract mixin class $DietResponseDtoCopyWith<$Res>  {
  factory $DietResponseDtoCopyWith(DietResponseDto value, $Res Function(DietResponseDto) _then) = _$DietResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '_id', defaultValue: '') String id,@JsonKey(defaultValue: '') String title,@JsonKey(defaultValue: '') String description, ImageDto? image,@JsonKey(defaultValue: 0) int calories,@JsonKey(name: 'durationInDays', defaultValue: 0) int duration,@JsonKey(fromJson: DietResponseDto._categoryFromJson) DietCategoryResponseDto category,@JsonKey(name: 'tags', defaultValue: []) List<String> tags,@JsonKey(name: 'dietRounds', defaultValue: []) List<DailyMealBreakdownDto> dailyMealBreakdown,@JsonKey(name: 'totalRatings', defaultValue: 0) dynamic totalRatings,@JsonKey(name: 'numberOfUsers', defaultValue: 0) dynamic totalUsers,@JsonKey(name: '__v') dynamic v
});


$ImageDtoCopyWith<$Res>? get image;$DietCategoryResponseDtoCopyWith<$Res> get category;

}
/// @nodoc
class _$DietResponseDtoCopyWithImpl<$Res>
    implements $DietResponseDtoCopyWith<$Res> {
  _$DietResponseDtoCopyWithImpl(this._self, this._then);

  final DietResponseDto _self;
  final $Res Function(DietResponseDto) _then;

/// Create a copy of DietResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = null,Object? image = freezed,Object? calories = null,Object? duration = null,Object? category = null,Object? tags = null,Object? dailyMealBreakdown = null,Object? totalRatings = freezed,Object? totalUsers = freezed,Object? v = freezed,}) {
  return _then(DietResponseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ImageDto?,calories: null == calories ? _self.calories : calories // ignore: cast_nullable_to_non_nullable
as int,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as DietCategoryResponseDto,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,dailyMealBreakdown: null == dailyMealBreakdown ? _self.dailyMealBreakdown : dailyMealBreakdown // ignore: cast_nullable_to_non_nullable
as List<DailyMealBreakdownDto>,totalRatings: freezed == totalRatings ? _self.totalRatings : totalRatings // ignore: cast_nullable_to_non_nullable
as dynamic,totalUsers: freezed == totalUsers ? _self.totalUsers : totalUsers // ignore: cast_nullable_to_non_nullable
as dynamic,v: freezed == v ? _self.v : v // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}
/// Create a copy of DietResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<$Res>? get image {
    if (_self.image == null) {
    return null;
  }

  return $ImageDtoCopyWith<$Res>(_self.image!, (value) {
    return _then(_self.copyWith(image: value));
  });
}/// Create a copy of DietResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DietCategoryResponseDtoCopyWith<$Res> get category {
  
  return $DietCategoryResponseDtoCopyWith<$Res>(_self.category, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}


/// Adds pattern-matching-related methods to [DietResponseDto].
extension DietResponseDtoPatterns on DietResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DietResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DietResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DietResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _DietResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DietResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _DietResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '_id', defaultValue: '')  String id, @JsonKey(defaultValue: '')  String title, @JsonKey(defaultValue: '')  String description,  ImageDto? image, @JsonKey(defaultValue: 0)  int calories, @JsonKey(name: 'durationInDays', defaultValue: 0)  int duration, @JsonKey(fromJson: DietResponseDto._categoryFromJson)  DietCategoryResponseDto category, @JsonKey(name: 'tags', defaultValue: [])  List<String> tags, @JsonKey(name: 'dietRounds', defaultValue: [])  List<DailyMealBreakdownDto> dailyMealBreakdown, @JsonKey(name: 'totalRatings', defaultValue: 0)  dynamic totalRatings, @JsonKey(name: 'numberOfUsers', defaultValue: 0)  dynamic totalUsers, @JsonKey(name: '__v')  dynamic v)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DietResponseDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.image,_that.calories,_that.duration,_that.category,_that.tags,_that.dailyMealBreakdown,_that.totalRatings,_that.totalUsers,_that.v);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '_id', defaultValue: '')  String id, @JsonKey(defaultValue: '')  String title, @JsonKey(defaultValue: '')  String description,  ImageDto? image, @JsonKey(defaultValue: 0)  int calories, @JsonKey(name: 'durationInDays', defaultValue: 0)  int duration, @JsonKey(fromJson: DietResponseDto._categoryFromJson)  DietCategoryResponseDto category, @JsonKey(name: 'tags', defaultValue: [])  List<String> tags, @JsonKey(name: 'dietRounds', defaultValue: [])  List<DailyMealBreakdownDto> dailyMealBreakdown, @JsonKey(name: 'totalRatings', defaultValue: 0)  dynamic totalRatings, @JsonKey(name: 'numberOfUsers', defaultValue: 0)  dynamic totalUsers, @JsonKey(name: '__v')  dynamic v)  $default,) {final _that = this;
switch (_that) {
case _DietResponseDto():
return $default(_that.id,_that.title,_that.description,_that.image,_that.calories,_that.duration,_that.category,_that.tags,_that.dailyMealBreakdown,_that.totalRatings,_that.totalUsers,_that.v);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '_id', defaultValue: '')  String id, @JsonKey(defaultValue: '')  String title, @JsonKey(defaultValue: '')  String description,  ImageDto? image, @JsonKey(defaultValue: 0)  int calories, @JsonKey(name: 'durationInDays', defaultValue: 0)  int duration, @JsonKey(fromJson: DietResponseDto._categoryFromJson)  DietCategoryResponseDto category, @JsonKey(name: 'tags', defaultValue: [])  List<String> tags, @JsonKey(name: 'dietRounds', defaultValue: [])  List<DailyMealBreakdownDto> dailyMealBreakdown, @JsonKey(name: 'totalRatings', defaultValue: 0)  dynamic totalRatings, @JsonKey(name: 'numberOfUsers', defaultValue: 0)  dynamic totalUsers, @JsonKey(name: '__v')  dynamic v)?  $default,) {final _that = this;
switch (_that) {
case _DietResponseDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.image,_that.calories,_that.duration,_that.category,_that.tags,_that.dailyMealBreakdown,_that.totalRatings,_that.totalUsers,_that.v);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _DietResponseDto extends DietResponseDto {
  const _DietResponseDto({@JsonKey(name: '_id', defaultValue: '') required this.id, @JsonKey(defaultValue: '') required this.title, @JsonKey(defaultValue: '') required this.description, required this.image, @JsonKey(defaultValue: 0) required this.calories, @JsonKey(name: 'durationInDays', defaultValue: 0) required this.duration, @JsonKey(fromJson: DietResponseDto._categoryFromJson) required this.category, @JsonKey(name: 'tags', defaultValue: []) required  List<String> tags, @JsonKey(name: 'dietRounds', defaultValue: []) required  List<DailyMealBreakdownDto> dailyMealBreakdown, @JsonKey(name: 'totalRatings', defaultValue: 0) required this.totalRatings, @JsonKey(name: 'numberOfUsers', defaultValue: 0) required this.totalUsers, @JsonKey(name: '__v') this.v}): _tags = tags,_dailyMealBreakdown = dailyMealBreakdown,super._();
  factory _DietResponseDto.fromJson(Map<String, dynamic> json) => _$DietResponseDtoFromJson(json);

@override@JsonKey(name: '_id', defaultValue: '') final  String id;
@override@JsonKey(defaultValue: '') final  String title;
@override@JsonKey(defaultValue: '') final  String description;
@override final  ImageDto? image;
@override@JsonKey(defaultValue: 0) final  int calories;
@override@JsonKey(name: 'durationInDays', defaultValue: 0) final  int duration;
@override@JsonKey(fromJson: DietResponseDto._categoryFromJson) final  DietCategoryResponseDto category;
 final  List<String> _tags;
@override@JsonKey(name: 'tags', defaultValue: []) List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  List<DailyMealBreakdownDto> _dailyMealBreakdown;
@override@JsonKey(name: 'dietRounds', defaultValue: []) List<DailyMealBreakdownDto> get dailyMealBreakdown {
  if (_dailyMealBreakdown is EqualUnmodifiableListView) return _dailyMealBreakdown;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dailyMealBreakdown);
}

@override@JsonKey(name: 'totalRatings', defaultValue: 0) final  dynamic totalRatings;
@override@JsonKey(name: 'numberOfUsers', defaultValue: 0) final  dynamic totalUsers;
@override@JsonKey(name: '__v') final  dynamic v;

/// Create a copy of DietResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DietResponseDtoCopyWith<_DietResponseDto> get copyWith => __$DietResponseDtoCopyWithImpl<_DietResponseDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DietResponseDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.image, image) || other.image == image)&&(identical(other.calories, calories) || other.calories == calories)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.category, category) || other.category == category)&&const DeepCollectionEquality().equals(other.tags, _tags)&&const DeepCollectionEquality().equals(other.dailyMealBreakdown, _dailyMealBreakdown)&&const DeepCollectionEquality().equals(other.totalRatings, totalRatings)&&const DeepCollectionEquality().equals(other.totalUsers, totalUsers)&&const DeepCollectionEquality().equals(other.v, v));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,description,image,calories,duration,category,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_dailyMealBreakdown),const DeepCollectionEquality().hash(totalRatings),const DeepCollectionEquality().hash(totalUsers),const DeepCollectionEquality().hash(v));
}

@override
String toString() {
    return 'DietResponseDto(id: $id, title: $title, description: $description, image: $image, calories: $calories, duration: $duration, category: $category, tags: $tags, dailyMealBreakdown: $dailyMealBreakdown, totalRatings: $totalRatings, totalUsers: $totalUsers, v: $v)';
}


}

/// @nodoc
abstract mixin class _$DietResponseDtoCopyWith<$Res> implements $DietResponseDtoCopyWith<$Res> {
  factory _$DietResponseDtoCopyWith(_DietResponseDto value, $Res Function(_DietResponseDto) _then) = __$DietResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '_id', defaultValue: '') String id,@JsonKey(defaultValue: '') String title,@JsonKey(defaultValue: '') String description, ImageDto? image,@JsonKey(defaultValue: 0) int calories,@JsonKey(name: 'durationInDays', defaultValue: 0) int duration,@JsonKey(fromJson: DietResponseDto._categoryFromJson) DietCategoryResponseDto category,@JsonKey(name: 'tags', defaultValue: []) List<String> tags,@JsonKey(name: 'dietRounds', defaultValue: []) List<DailyMealBreakdownDto> dailyMealBreakdown,@JsonKey(name: 'totalRatings', defaultValue: 0) dynamic totalRatings,@JsonKey(name: 'numberOfUsers', defaultValue: 0) dynamic totalUsers,@JsonKey(name: '__v') dynamic v
});


@override $ImageDtoCopyWith<$Res>? get image;@override $DietCategoryResponseDtoCopyWith<$Res> get category;

}
/// @nodoc
class __$DietResponseDtoCopyWithImpl<$Res>
    implements _$DietResponseDtoCopyWith<$Res> {
  __$DietResponseDtoCopyWithImpl(this._self, this._then);

  final _DietResponseDto _self;
  final $Res Function(_DietResponseDto) _then;

/// Create a copy of DietResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? image = freezed,Object? calories = null,Object? duration = null,Object? category = null,Object? tags = null,Object? dailyMealBreakdown = null,Object? totalRatings = freezed,Object? totalUsers = freezed,Object? v = freezed,}) {
  return _then(_DietResponseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ImageDto?,calories: null == calories ? _self.calories : calories // ignore: cast_nullable_to_non_nullable
as int,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as DietCategoryResponseDto,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,dailyMealBreakdown: null == dailyMealBreakdown ? _self._dailyMealBreakdown : dailyMealBreakdown // ignore: cast_nullable_to_non_nullable
as List<DailyMealBreakdownDto>,totalRatings: freezed == totalRatings ? _self.totalRatings : totalRatings // ignore: cast_nullable_to_non_nullable
as dynamic,totalUsers: freezed == totalUsers ? _self.totalUsers : totalUsers // ignore: cast_nullable_to_non_nullable
as dynamic,v: freezed == v ? _self.v : v // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}

/// Create a copy of DietResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<$Res>? get image {
    if (_self.image == null) {
    return null;
  }

  return $ImageDtoCopyWith<$Res>(_self.image!, (value) {
    return _then(_self.copyWith(image: value));
  });
}/// Create a copy of DietResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DietCategoryResponseDtoCopyWith<$Res> get category {
  
  return $DietCategoryResponseDtoCopyWith<$Res>(_self.category, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}


/// @nodoc
mixin _$ImageDto {

@JsonKey(defaultValue: '') String get imageUrl;@JsonKey(defaultValue: '') String get publicId;
/// Create a copy of ImageDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<ImageDto> get copyWith => _$ImageDtoCopyWithImpl<ImageDto>(this as ImageDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ImageDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageDto&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.publicId, _this.publicId) || other.publicId == _this.publicId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImageDto;
  return Object.hash(runtimeType,_this.imageUrl,_this.publicId);
}

@override
String toString() {
  final _this = this as ImageDto;
  return 'ImageDto(imageUrl: ${_this.imageUrl}, publicId: ${_this.publicId})';
}


}

/// @nodoc
abstract mixin class $ImageDtoCopyWith<$Res>  {
  factory $ImageDtoCopyWith(ImageDto value, $Res Function(ImageDto) _then) = _$ImageDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(defaultValue: '') String imageUrl,@JsonKey(defaultValue: '') String publicId
});




}
/// @nodoc
class _$ImageDtoCopyWithImpl<$Res>
    implements $ImageDtoCopyWith<$Res> {
  _$ImageDtoCopyWithImpl(this._self, this._then);

  final ImageDto _self;
  final $Res Function(ImageDto) _then;

/// Create a copy of ImageDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? imageUrl = null,Object? publicId = null,}) {
  return _then(ImageDto(
imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,publicId: null == publicId ? _self.publicId : publicId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ImageDto].
extension ImageDtoPatterns on ImageDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImageDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImageDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImageDto value)  $default,){
final _that = this;
switch (_that) {
case _ImageDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImageDto value)?  $default,){
final _that = this;
switch (_that) {
case _ImageDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(defaultValue: '')  String imageUrl, @JsonKey(defaultValue: '')  String publicId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImageDto() when $default != null:
return $default(_that.imageUrl,_that.publicId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(defaultValue: '')  String imageUrl, @JsonKey(defaultValue: '')  String publicId)  $default,) {final _that = this;
switch (_that) {
case _ImageDto():
return $default(_that.imageUrl,_that.publicId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(defaultValue: '')  String imageUrl, @JsonKey(defaultValue: '')  String publicId)?  $default,) {final _that = this;
switch (_that) {
case _ImageDto() when $default != null:
return $default(_that.imageUrl,_that.publicId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _ImageDto extends ImageDto {
  const _ImageDto({@JsonKey(defaultValue: '') required this.imageUrl, @JsonKey(defaultValue: '') required this.publicId}): super._();
  factory _ImageDto.fromJson(Map<String, dynamic> json) => _$ImageDtoFromJson(json);

@override@JsonKey(defaultValue: '') final  String imageUrl;
@override@JsonKey(defaultValue: '') final  String publicId;

/// Create a copy of ImageDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImageDtoCopyWith<_ImageDto> get copyWith => __$ImageDtoCopyWithImpl<_ImageDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImageDto&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.publicId, publicId) || other.publicId == publicId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,imageUrl,publicId);
}

@override
String toString() {
    return 'ImageDto(imageUrl: $imageUrl, publicId: $publicId)';
}


}

/// @nodoc
abstract mixin class _$ImageDtoCopyWith<$Res> implements $ImageDtoCopyWith<$Res> {
  factory _$ImageDtoCopyWith(_ImageDto value, $Res Function(_ImageDto) _then) = __$ImageDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(defaultValue: '') String imageUrl,@JsonKey(defaultValue: '') String publicId
});




}
/// @nodoc
class __$ImageDtoCopyWithImpl<$Res>
    implements _$ImageDtoCopyWith<$Res> {
  __$ImageDtoCopyWithImpl(this._self, this._then);

  final _ImageDto _self;
  final $Res Function(_ImageDto) _then;

/// Create a copy of ImageDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? imageUrl = null,Object? publicId = null,}) {
  return _then(_ImageDto(
imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,publicId: null == publicId ? _self.publicId : publicId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$MealPlanResponseDto {

@JsonKey(defaultValue: '') String get mealTitle;@JsonKey(defaultValue: '') String get mealType;@JsonKey(defaultValue: '') String get status;@JsonKey(name: 'carbs', defaultValue: 0) int get crabs;@JsonKey(defaultValue: 0) int get protein;@JsonKey(defaultValue: 0) int get fats;@JsonKey(defaultValue: 0) int get calories;@JsonKey(defaultValue: '') String get recommendedTime;@JsonKey(defaultValue: '') String get missedBy;@JsonKey(name: '_id', defaultValue: '') String get id;
/// Create a copy of MealPlanResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MealPlanResponseDtoCopyWith<MealPlanResponseDto> get copyWith => _$MealPlanResponseDtoCopyWithImpl<MealPlanResponseDto>(this as MealPlanResponseDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MealPlanResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MealPlanResponseDto&&(identical(other.mealTitle, _this.mealTitle) || other.mealTitle == _this.mealTitle)&&(identical(other.mealType, _this.mealType) || other.mealType == _this.mealType)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.crabs, _this.crabs) || other.crabs == _this.crabs)&&(identical(other.protein, _this.protein) || other.protein == _this.protein)&&(identical(other.fats, _this.fats) || other.fats == _this.fats)&&(identical(other.calories, _this.calories) || other.calories == _this.calories)&&(identical(other.recommendedTime, _this.recommendedTime) || other.recommendedTime == _this.recommendedTime)&&(identical(other.missedBy, _this.missedBy) || other.missedBy == _this.missedBy)&&(identical(other.id, _this.id) || other.id == _this.id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MealPlanResponseDto;
  return Object.hash(runtimeType,_this.mealTitle,_this.mealType,_this.status,_this.crabs,_this.protein,_this.fats,_this.calories,_this.recommendedTime,_this.missedBy,_this.id);
}

@override
String toString() {
  final _this = this as MealPlanResponseDto;
  return 'MealPlanResponseDto(mealTitle: ${_this.mealTitle}, mealType: ${_this.mealType}, status: ${_this.status}, crabs: ${_this.crabs}, protein: ${_this.protein}, fats: ${_this.fats}, calories: ${_this.calories}, recommendedTime: ${_this.recommendedTime}, missedBy: ${_this.missedBy}, id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $MealPlanResponseDtoCopyWith<$Res>  {
  factory $MealPlanResponseDtoCopyWith(MealPlanResponseDto value, $Res Function(MealPlanResponseDto) _then) = _$MealPlanResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(defaultValue: '') String mealTitle,@JsonKey(defaultValue: '') String mealType,@JsonKey(defaultValue: '') String status,@JsonKey(name: 'carbs', defaultValue: 0) int crabs,@JsonKey(defaultValue: 0) int protein,@JsonKey(defaultValue: 0) int fats,@JsonKey(defaultValue: 0) int calories,@JsonKey(defaultValue: '') String recommendedTime,@JsonKey(defaultValue: '') String missedBy,@JsonKey(name: '_id', defaultValue: '') String id
});




}
/// @nodoc
class _$MealPlanResponseDtoCopyWithImpl<$Res>
    implements $MealPlanResponseDtoCopyWith<$Res> {
  _$MealPlanResponseDtoCopyWithImpl(this._self, this._then);

  final MealPlanResponseDto _self;
  final $Res Function(MealPlanResponseDto) _then;

/// Create a copy of MealPlanResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mealTitle = null,Object? mealType = null,Object? status = null,Object? crabs = null,Object? protein = null,Object? fats = null,Object? calories = null,Object? recommendedTime = null,Object? missedBy = null,Object? id = null,}) {
  return _then(MealPlanResponseDto(
mealTitle: null == mealTitle ? _self.mealTitle : mealTitle // ignore: cast_nullable_to_non_nullable
as String,mealType: null == mealType ? _self.mealType : mealType // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,crabs: null == crabs ? _self.crabs : crabs // ignore: cast_nullable_to_non_nullable
as int,protein: null == protein ? _self.protein : protein // ignore: cast_nullable_to_non_nullable
as int,fats: null == fats ? _self.fats : fats // ignore: cast_nullable_to_non_nullable
as int,calories: null == calories ? _self.calories : calories // ignore: cast_nullable_to_non_nullable
as int,recommendedTime: null == recommendedTime ? _self.recommendedTime : recommendedTime // ignore: cast_nullable_to_non_nullable
as String,missedBy: null == missedBy ? _self.missedBy : missedBy // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MealPlanResponseDto].
extension MealPlanResponseDtoPatterns on MealPlanResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MealPlanResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MealPlanResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MealPlanResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _MealPlanResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MealPlanResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _MealPlanResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(defaultValue: '')  String mealTitle, @JsonKey(defaultValue: '')  String mealType, @JsonKey(defaultValue: '')  String status, @JsonKey(name: 'carbs', defaultValue: 0)  int crabs, @JsonKey(defaultValue: 0)  int protein, @JsonKey(defaultValue: 0)  int fats, @JsonKey(defaultValue: 0)  int calories, @JsonKey(defaultValue: '')  String recommendedTime, @JsonKey(defaultValue: '')  String missedBy, @JsonKey(name: '_id', defaultValue: '')  String id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MealPlanResponseDto() when $default != null:
return $default(_that.mealTitle,_that.mealType,_that.status,_that.crabs,_that.protein,_that.fats,_that.calories,_that.recommendedTime,_that.missedBy,_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(defaultValue: '')  String mealTitle, @JsonKey(defaultValue: '')  String mealType, @JsonKey(defaultValue: '')  String status, @JsonKey(name: 'carbs', defaultValue: 0)  int crabs, @JsonKey(defaultValue: 0)  int protein, @JsonKey(defaultValue: 0)  int fats, @JsonKey(defaultValue: 0)  int calories, @JsonKey(defaultValue: '')  String recommendedTime, @JsonKey(defaultValue: '')  String missedBy, @JsonKey(name: '_id', defaultValue: '')  String id)  $default,) {final _that = this;
switch (_that) {
case _MealPlanResponseDto():
return $default(_that.mealTitle,_that.mealType,_that.status,_that.crabs,_that.protein,_that.fats,_that.calories,_that.recommendedTime,_that.missedBy,_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(defaultValue: '')  String mealTitle, @JsonKey(defaultValue: '')  String mealType, @JsonKey(defaultValue: '')  String status, @JsonKey(name: 'carbs', defaultValue: 0)  int crabs, @JsonKey(defaultValue: 0)  int protein, @JsonKey(defaultValue: 0)  int fats, @JsonKey(defaultValue: 0)  int calories, @JsonKey(defaultValue: '')  String recommendedTime, @JsonKey(defaultValue: '')  String missedBy, @JsonKey(name: '_id', defaultValue: '')  String id)?  $default,) {final _that = this;
switch (_that) {
case _MealPlanResponseDto() when $default != null:
return $default(_that.mealTitle,_that.mealType,_that.status,_that.crabs,_that.protein,_that.fats,_that.calories,_that.recommendedTime,_that.missedBy,_that.id);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _MealPlanResponseDto extends MealPlanResponseDto {
  const _MealPlanResponseDto({@JsonKey(defaultValue: '') required this.mealTitle, @JsonKey(defaultValue: '') required this.mealType, @JsonKey(defaultValue: '') required this.status, @JsonKey(name: 'carbs', defaultValue: 0) required this.crabs, @JsonKey(defaultValue: 0) required this.protein, @JsonKey(defaultValue: 0) required this.fats, @JsonKey(defaultValue: 0) required this.calories, @JsonKey(defaultValue: '') required this.recommendedTime, @JsonKey(defaultValue: '') required this.missedBy, @JsonKey(name: '_id', defaultValue: '') required this.id}): super._();
  factory _MealPlanResponseDto.fromJson(Map<String, dynamic> json) => _$MealPlanResponseDtoFromJson(json);

@override@JsonKey(defaultValue: '') final  String mealTitle;
@override@JsonKey(defaultValue: '') final  String mealType;
@override@JsonKey(defaultValue: '') final  String status;
@override@JsonKey(name: 'carbs', defaultValue: 0) final  int crabs;
@override@JsonKey(defaultValue: 0) final  int protein;
@override@JsonKey(defaultValue: 0) final  int fats;
@override@JsonKey(defaultValue: 0) final  int calories;
@override@JsonKey(defaultValue: '') final  String recommendedTime;
@override@JsonKey(defaultValue: '') final  String missedBy;
@override@JsonKey(name: '_id', defaultValue: '') final  String id;

/// Create a copy of MealPlanResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MealPlanResponseDtoCopyWith<_MealPlanResponseDto> get copyWith => __$MealPlanResponseDtoCopyWithImpl<_MealPlanResponseDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MealPlanResponseDto&&(identical(other.mealTitle, mealTitle) || other.mealTitle == mealTitle)&&(identical(other.mealType, mealType) || other.mealType == mealType)&&(identical(other.status, status) || other.status == status)&&(identical(other.crabs, crabs) || other.crabs == crabs)&&(identical(other.protein, protein) || other.protein == protein)&&(identical(other.fats, fats) || other.fats == fats)&&(identical(other.calories, calories) || other.calories == calories)&&(identical(other.recommendedTime, recommendedTime) || other.recommendedTime == recommendedTime)&&(identical(other.missedBy, missedBy) || other.missedBy == missedBy)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,mealTitle,mealType,status,crabs,protein,fats,calories,recommendedTime,missedBy,id);
}

@override
String toString() {
    return 'MealPlanResponseDto(mealTitle: $mealTitle, mealType: $mealType, status: $status, crabs: $crabs, protein: $protein, fats: $fats, calories: $calories, recommendedTime: $recommendedTime, missedBy: $missedBy, id: $id)';
}


}

/// @nodoc
abstract mixin class _$MealPlanResponseDtoCopyWith<$Res> implements $MealPlanResponseDtoCopyWith<$Res> {
  factory _$MealPlanResponseDtoCopyWith(_MealPlanResponseDto value, $Res Function(_MealPlanResponseDto) _then) = __$MealPlanResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(defaultValue: '') String mealTitle,@JsonKey(defaultValue: '') String mealType,@JsonKey(defaultValue: '') String status,@JsonKey(name: 'carbs', defaultValue: 0) int crabs,@JsonKey(defaultValue: 0) int protein,@JsonKey(defaultValue: 0) int fats,@JsonKey(defaultValue: 0) int calories,@JsonKey(defaultValue: '') String recommendedTime,@JsonKey(defaultValue: '') String missedBy,@JsonKey(name: '_id', defaultValue: '') String id
});




}
/// @nodoc
class __$MealPlanResponseDtoCopyWithImpl<$Res>
    implements _$MealPlanResponseDtoCopyWith<$Res> {
  __$MealPlanResponseDtoCopyWithImpl(this._self, this._then);

  final _MealPlanResponseDto _self;
  final $Res Function(_MealPlanResponseDto) _then;

/// Create a copy of MealPlanResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mealTitle = null,Object? mealType = null,Object? status = null,Object? crabs = null,Object? protein = null,Object? fats = null,Object? calories = null,Object? recommendedTime = null,Object? missedBy = null,Object? id = null,}) {
  return _then(_MealPlanResponseDto(
mealTitle: null == mealTitle ? _self.mealTitle : mealTitle // ignore: cast_nullable_to_non_nullable
as String,mealType: null == mealType ? _self.mealType : mealType // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,crabs: null == crabs ? _self.crabs : crabs // ignore: cast_nullable_to_non_nullable
as int,protein: null == protein ? _self.protein : protein // ignore: cast_nullable_to_non_nullable
as int,fats: null == fats ? _self.fats : fats // ignore: cast_nullable_to_non_nullable
as int,calories: null == calories ? _self.calories : calories // ignore: cast_nullable_to_non_nullable
as int,recommendedTime: null == recommendedTime ? _self.recommendedTime : recommendedTime // ignore: cast_nullable_to_non_nullable
as String,missedBy: null == missedBy ? _self.missedBy : missedBy // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$DailyMealBreakdownDto {

@JsonKey(name: '_id', defaultValue: '') String get id;@JsonKey(defaultValue: '') String get dayLabel;@JsonKey(name: 'dayDate') DateTime? get date;@JsonKey(defaultValue: []) List<MealPlanResponseDto> get meals;
/// Create a copy of DailyMealBreakdownDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyMealBreakdownDtoCopyWith<DailyMealBreakdownDto> get copyWith => _$DailyMealBreakdownDtoCopyWithImpl<DailyMealBreakdownDto>(this as DailyMealBreakdownDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DailyMealBreakdownDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyMealBreakdownDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.dayLabel, _this.dayLabel) || other.dayLabel == _this.dayLabel)&&(identical(other.date, _this.date) || other.date == _this.date)&&const DeepCollectionEquality().equals(other.meals, _this.meals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DailyMealBreakdownDto;
  return Object.hash(runtimeType,_this.id,_this.dayLabel,_this.date,const DeepCollectionEquality().hash(_this.meals));
}

@override
String toString() {
  final _this = this as DailyMealBreakdownDto;
  return 'DailyMealBreakdownDto(id: ${_this.id}, dayLabel: ${_this.dayLabel}, date: ${_this.date}, meals: ${_this.meals})';
}


}

/// @nodoc
abstract mixin class $DailyMealBreakdownDtoCopyWith<$Res>  {
  factory $DailyMealBreakdownDtoCopyWith(DailyMealBreakdownDto value, $Res Function(DailyMealBreakdownDto) _then) = _$DailyMealBreakdownDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '_id', defaultValue: '') String id,@JsonKey(defaultValue: '') String dayLabel,@JsonKey(name: 'dayDate') DateTime? date,@JsonKey(defaultValue: []) List<MealPlanResponseDto> meals
});




}
/// @nodoc
class _$DailyMealBreakdownDtoCopyWithImpl<$Res>
    implements $DailyMealBreakdownDtoCopyWith<$Res> {
  _$DailyMealBreakdownDtoCopyWithImpl(this._self, this._then);

  final DailyMealBreakdownDto _self;
  final $Res Function(DailyMealBreakdownDto) _then;

/// Create a copy of DailyMealBreakdownDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? dayLabel = null,Object? date = freezed,Object? meals = null,}) {
  return _then(DailyMealBreakdownDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dayLabel: null == dayLabel ? _self.dayLabel : dayLabel // ignore: cast_nullable_to_non_nullable
as String,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,meals: null == meals ? _self.meals : meals // ignore: cast_nullable_to_non_nullable
as List<MealPlanResponseDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [DailyMealBreakdownDto].
extension DailyMealBreakdownDtoPatterns on DailyMealBreakdownDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyMealBreakdownDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyMealBreakdownDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyMealBreakdownDto value)  $default,){
final _that = this;
switch (_that) {
case _DailyMealBreakdownDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyMealBreakdownDto value)?  $default,){
final _that = this;
switch (_that) {
case _DailyMealBreakdownDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '_id', defaultValue: '')  String id, @JsonKey(defaultValue: '')  String dayLabel, @JsonKey(name: 'dayDate')  DateTime? date, @JsonKey(defaultValue: [])  List<MealPlanResponseDto> meals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyMealBreakdownDto() when $default != null:
return $default(_that.id,_that.dayLabel,_that.date,_that.meals);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '_id', defaultValue: '')  String id, @JsonKey(defaultValue: '')  String dayLabel, @JsonKey(name: 'dayDate')  DateTime? date, @JsonKey(defaultValue: [])  List<MealPlanResponseDto> meals)  $default,) {final _that = this;
switch (_that) {
case _DailyMealBreakdownDto():
return $default(_that.id,_that.dayLabel,_that.date,_that.meals);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '_id', defaultValue: '')  String id, @JsonKey(defaultValue: '')  String dayLabel, @JsonKey(name: 'dayDate')  DateTime? date, @JsonKey(defaultValue: [])  List<MealPlanResponseDto> meals)?  $default,) {final _that = this;
switch (_that) {
case _DailyMealBreakdownDto() when $default != null:
return $default(_that.id,_that.dayLabel,_that.date,_that.meals);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _DailyMealBreakdownDto extends DailyMealBreakdownDto {
  const _DailyMealBreakdownDto({@JsonKey(name: '_id', defaultValue: '') required this.id, @JsonKey(defaultValue: '') required this.dayLabel, @JsonKey(name: 'dayDate') this.date, @JsonKey(defaultValue: []) required  List<MealPlanResponseDto> meals}): _meals = meals,super._();
  factory _DailyMealBreakdownDto.fromJson(Map<String, dynamic> json) => _$DailyMealBreakdownDtoFromJson(json);

@override@JsonKey(name: '_id', defaultValue: '') final  String id;
@override@JsonKey(defaultValue: '') final  String dayLabel;
@override@JsonKey(name: 'dayDate') final  DateTime? date;
 final  List<MealPlanResponseDto> _meals;
@override@JsonKey(defaultValue: []) List<MealPlanResponseDto> get meals {
  if (_meals is EqualUnmodifiableListView) return _meals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_meals);
}


/// Create a copy of DailyMealBreakdownDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyMealBreakdownDtoCopyWith<_DailyMealBreakdownDto> get copyWith => __$DailyMealBreakdownDtoCopyWithImpl<_DailyMealBreakdownDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyMealBreakdownDto&&(identical(other.id, id) || other.id == id)&&(identical(other.dayLabel, dayLabel) || other.dayLabel == dayLabel)&&(identical(other.date, date) || other.date == date)&&const DeepCollectionEquality().equals(other.meals, _meals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,dayLabel,date,const DeepCollectionEquality().hash(_meals));
}

@override
String toString() {
    return 'DailyMealBreakdownDto(id: $id, dayLabel: $dayLabel, date: $date, meals: $meals)';
}


}

/// @nodoc
abstract mixin class _$DailyMealBreakdownDtoCopyWith<$Res> implements $DailyMealBreakdownDtoCopyWith<$Res> {
  factory _$DailyMealBreakdownDtoCopyWith(_DailyMealBreakdownDto value, $Res Function(_DailyMealBreakdownDto) _then) = __$DailyMealBreakdownDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '_id', defaultValue: '') String id,@JsonKey(defaultValue: '') String dayLabel,@JsonKey(name: 'dayDate') DateTime? date,@JsonKey(defaultValue: []) List<MealPlanResponseDto> meals
});




}
/// @nodoc
class __$DailyMealBreakdownDtoCopyWithImpl<$Res>
    implements _$DailyMealBreakdownDtoCopyWith<$Res> {
  __$DailyMealBreakdownDtoCopyWithImpl(this._self, this._then);

  final _DailyMealBreakdownDto _self;
  final $Res Function(_DailyMealBreakdownDto) _then;

/// Create a copy of DailyMealBreakdownDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? dayLabel = null,Object? date = freezed,Object? meals = null,}) {
  return _then(_DailyMealBreakdownDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dayLabel: null == dayLabel ? _self.dayLabel : dayLabel // ignore: cast_nullable_to_non_nullable
as String,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,meals: null == meals ? _self._meals : meals // ignore: cast_nullable_to_non_nullable
as List<MealPlanResponseDto>,
  ));
}


}

// dart format on
