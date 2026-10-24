// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'health_nugget_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HealthNuggetDto {

 String get createdAt; int get downloads; String get id; int get likes; int get shares; String get title; bool get hasLiked; String get updatedAt;
/// Create a copy of HealthNuggetDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HealthNuggetDtoCopyWith<HealthNuggetDto> get copyWith => _$HealthNuggetDtoCopyWithImpl<HealthNuggetDto>(this as HealthNuggetDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HealthNuggetDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HealthNuggetDto&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.downloads, _this.downloads) || other.downloads == _this.downloads)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.likes, _this.likes) || other.likes == _this.likes)&&(identical(other.shares, _this.shares) || other.shares == _this.shares)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.hasLiked, _this.hasLiked) || other.hasLiked == _this.hasLiked)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HealthNuggetDto;
  return Object.hash(runtimeType,_this.createdAt,_this.downloads,_this.id,_this.likes,_this.shares,_this.title,_this.hasLiked,_this.updatedAt);
}

@override
String toString() {
  final _this = this as HealthNuggetDto;
  return 'HealthNuggetDto(createdAt: ${_this.createdAt}, downloads: ${_this.downloads}, id: ${_this.id}, likes: ${_this.likes}, shares: ${_this.shares}, title: ${_this.title}, hasLiked: ${_this.hasLiked}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $HealthNuggetDtoCopyWith<$Res>  {
  factory $HealthNuggetDtoCopyWith(HealthNuggetDto value, $Res Function(HealthNuggetDto) _then) = _$HealthNuggetDtoCopyWithImpl;
@useResult
$Res call({
 String createdAt, int downloads, String id, int likes, int shares, String title, bool hasLiked, String updatedAt
});




}
/// @nodoc
class _$HealthNuggetDtoCopyWithImpl<$Res>
    implements $HealthNuggetDtoCopyWith<$Res> {
  _$HealthNuggetDtoCopyWithImpl(this._self, this._then);

  final HealthNuggetDto _self;
  final $Res Function(HealthNuggetDto) _then;

/// Create a copy of HealthNuggetDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? createdAt = null,Object? downloads = null,Object? id = null,Object? likes = null,Object? shares = null,Object? title = null,Object? hasLiked = null,Object? updatedAt = null,}) {
  return _then(HealthNuggetDto(
createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,downloads: null == downloads ? _self.downloads : downloads // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,likes: null == likes ? _self.likes : likes // ignore: cast_nullable_to_non_nullable
as int,shares: null == shares ? _self.shares : shares // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,hasLiked: null == hasLiked ? _self.hasLiked : hasLiked // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HealthNuggetDto].
extension HealthNuggetDtoPatterns on HealthNuggetDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HealthNuggetDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HealthNuggetDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HealthNuggetDto value)  $default,){
final _that = this;
switch (_that) {
case _HealthNuggetDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HealthNuggetDto value)?  $default,){
final _that = this;
switch (_that) {
case _HealthNuggetDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String createdAt,  int downloads,  String id,  int likes,  int shares,  String title,  bool hasLiked,  String updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HealthNuggetDto() when $default != null:
return $default(_that.createdAt,_that.downloads,_that.id,_that.likes,_that.shares,_that.title,_that.hasLiked,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String createdAt,  int downloads,  String id,  int likes,  int shares,  String title,  bool hasLiked,  String updatedAt)  $default,) {final _that = this;
switch (_that) {
case _HealthNuggetDto():
return $default(_that.createdAt,_that.downloads,_that.id,_that.likes,_that.shares,_that.title,_that.hasLiked,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String createdAt,  int downloads,  String id,  int likes,  int shares,  String title,  bool hasLiked,  String updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _HealthNuggetDto() when $default != null:
return $default(_that.createdAt,_that.downloads,_that.id,_that.likes,_that.shares,_that.title,_that.hasLiked,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _HealthNuggetDto extends HealthNuggetDto {
  const _HealthNuggetDto({required this.createdAt, required this.downloads, required this.id, required this.likes, required this.shares, required this.title, required this.hasLiked, required this.updatedAt}): super._();
  factory _HealthNuggetDto.fromJson(Map<String, dynamic> json) => _$HealthNuggetDtoFromJson(json);

@override final  String createdAt;
@override final  int downloads;
@override final  String id;
@override final  int likes;
@override final  int shares;
@override final  String title;
@override final  bool hasLiked;
@override final  String updatedAt;

/// Create a copy of HealthNuggetDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HealthNuggetDtoCopyWith<_HealthNuggetDto> get copyWith => __$HealthNuggetDtoCopyWithImpl<_HealthNuggetDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HealthNuggetDto&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.downloads, downloads) || other.downloads == downloads)&&(identical(other.id, id) || other.id == id)&&(identical(other.likes, likes) || other.likes == likes)&&(identical(other.shares, shares) || other.shares == shares)&&(identical(other.title, title) || other.title == title)&&(identical(other.hasLiked, hasLiked) || other.hasLiked == hasLiked)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,createdAt,downloads,id,likes,shares,title,hasLiked,updatedAt);
}

@override
String toString() {
    return 'HealthNuggetDto(createdAt: $createdAt, downloads: $downloads, id: $id, likes: $likes, shares: $shares, title: $title, hasLiked: $hasLiked, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$HealthNuggetDtoCopyWith<$Res> implements $HealthNuggetDtoCopyWith<$Res> {
  factory _$HealthNuggetDtoCopyWith(_HealthNuggetDto value, $Res Function(_HealthNuggetDto) _then) = __$HealthNuggetDtoCopyWithImpl;
@override @useResult
$Res call({
 String createdAt, int downloads, String id, int likes, int shares, String title, bool hasLiked, String updatedAt
});




}
/// @nodoc
class __$HealthNuggetDtoCopyWithImpl<$Res>
    implements _$HealthNuggetDtoCopyWith<$Res> {
  __$HealthNuggetDtoCopyWithImpl(this._self, this._then);

  final _HealthNuggetDto _self;
  final $Res Function(_HealthNuggetDto) _then;

/// Create a copy of HealthNuggetDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? createdAt = null,Object? downloads = null,Object? id = null,Object? likes = null,Object? shares = null,Object? title = null,Object? hasLiked = null,Object? updatedAt = null,}) {
  return _then(_HealthNuggetDto(
createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,downloads: null == downloads ? _self.downloads : downloads // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,likes: null == likes ? _self.likes : likes // ignore: cast_nullable_to_non_nullable
as int,shares: null == shares ? _self.shares : shares // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,hasLiked: null == hasLiked ? _self.hasLiked : hasLiked // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
