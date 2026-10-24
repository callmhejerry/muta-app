// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'health_nugget_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HealthNuggetEntity {

 String get id; String get healthNugget; int get likes; int get downloads; int get shares; bool get hasLiked;
/// Create a copy of HealthNuggetEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HealthNuggetEntityCopyWith<HealthNuggetEntity> get copyWith => _$HealthNuggetEntityCopyWithImpl<HealthNuggetEntity>(this as HealthNuggetEntity, _$identity);

  /// Serializes this HealthNuggetEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HealthNuggetEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HealthNuggetEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.healthNugget, _this.healthNugget) || other.healthNugget == _this.healthNugget)&&(identical(other.likes, _this.likes) || other.likes == _this.likes)&&(identical(other.downloads, _this.downloads) || other.downloads == _this.downloads)&&(identical(other.shares, _this.shares) || other.shares == _this.shares)&&(identical(other.hasLiked, _this.hasLiked) || other.hasLiked == _this.hasLiked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HealthNuggetEntity;
  return Object.hash(runtimeType,_this.id,_this.healthNugget,_this.likes,_this.downloads,_this.shares,_this.hasLiked);
}

@override
String toString() {
  final _this = this as HealthNuggetEntity;
  return 'HealthNuggetEntity(id: ${_this.id}, healthNugget: ${_this.healthNugget}, likes: ${_this.likes}, downloads: ${_this.downloads}, shares: ${_this.shares}, hasLiked: ${_this.hasLiked})';
}


}

/// @nodoc
abstract mixin class $HealthNuggetEntityCopyWith<$Res>  {
  factory $HealthNuggetEntityCopyWith(HealthNuggetEntity value, $Res Function(HealthNuggetEntity) _then) = _$HealthNuggetEntityCopyWithImpl;
@useResult
$Res call({
 String id, String healthNugget, int likes, int downloads, int shares, bool hasLiked
});




}
/// @nodoc
class _$HealthNuggetEntityCopyWithImpl<$Res>
    implements $HealthNuggetEntityCopyWith<$Res> {
  _$HealthNuggetEntityCopyWithImpl(this._self, this._then);

  final HealthNuggetEntity _self;
  final $Res Function(HealthNuggetEntity) _then;

/// Create a copy of HealthNuggetEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? healthNugget = null,Object? likes = null,Object? downloads = null,Object? shares = null,Object? hasLiked = null,}) {
  return _then(HealthNuggetEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,healthNugget: null == healthNugget ? _self.healthNugget : healthNugget // ignore: cast_nullable_to_non_nullable
as String,likes: null == likes ? _self.likes : likes // ignore: cast_nullable_to_non_nullable
as int,downloads: null == downloads ? _self.downloads : downloads // ignore: cast_nullable_to_non_nullable
as int,shares: null == shares ? _self.shares : shares // ignore: cast_nullable_to_non_nullable
as int,hasLiked: null == hasLiked ? _self.hasLiked : hasLiked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [HealthNuggetEntity].
extension HealthNuggetEntityPatterns on HealthNuggetEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HealthNuggetEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HealthNuggetEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HealthNuggetEntity value)  $default,){
final _that = this;
switch (_that) {
case _HealthNuggetEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HealthNuggetEntity value)?  $default,){
final _that = this;
switch (_that) {
case _HealthNuggetEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String healthNugget,  int likes,  int downloads,  int shares,  bool hasLiked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HealthNuggetEntity() when $default != null:
return $default(_that.id,_that.healthNugget,_that.likes,_that.downloads,_that.shares,_that.hasLiked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String healthNugget,  int likes,  int downloads,  int shares,  bool hasLiked)  $default,) {final _that = this;
switch (_that) {
case _HealthNuggetEntity():
return $default(_that.id,_that.healthNugget,_that.likes,_that.downloads,_that.shares,_that.hasLiked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String healthNugget,  int likes,  int downloads,  int shares,  bool hasLiked)?  $default,) {final _that = this;
switch (_that) {
case _HealthNuggetEntity() when $default != null:
return $default(_that.id,_that.healthNugget,_that.likes,_that.downloads,_that.shares,_that.hasLiked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HealthNuggetEntity extends HealthNuggetEntity {
  const _HealthNuggetEntity({required this.id, required this.healthNugget, required this.likes, required this.downloads, required this.shares, required this.hasLiked}): super._();
  factory _HealthNuggetEntity.fromJson(Map<String, dynamic> json) => _$HealthNuggetEntityFromJson(json);

@override final  String id;
@override final  String healthNugget;
@override final  int likes;
@override final  int downloads;
@override final  int shares;
@override final  bool hasLiked;

/// Create a copy of HealthNuggetEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HealthNuggetEntityCopyWith<_HealthNuggetEntity> get copyWith => __$HealthNuggetEntityCopyWithImpl<_HealthNuggetEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HealthNuggetEntityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HealthNuggetEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.healthNugget, healthNugget) || other.healthNugget == healthNugget)&&(identical(other.likes, likes) || other.likes == likes)&&(identical(other.downloads, downloads) || other.downloads == downloads)&&(identical(other.shares, shares) || other.shares == shares)&&(identical(other.hasLiked, hasLiked) || other.hasLiked == hasLiked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,healthNugget,likes,downloads,shares,hasLiked);
}

@override
String toString() {
    return 'HealthNuggetEntity(id: $id, healthNugget: $healthNugget, likes: $likes, downloads: $downloads, shares: $shares, hasLiked: $hasLiked)';
}


}

/// @nodoc
abstract mixin class _$HealthNuggetEntityCopyWith<$Res> implements $HealthNuggetEntityCopyWith<$Res> {
  factory _$HealthNuggetEntityCopyWith(_HealthNuggetEntity value, $Res Function(_HealthNuggetEntity) _then) = __$HealthNuggetEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String healthNugget, int likes, int downloads, int shares, bool hasLiked
});




}
/// @nodoc
class __$HealthNuggetEntityCopyWithImpl<$Res>
    implements _$HealthNuggetEntityCopyWith<$Res> {
  __$HealthNuggetEntityCopyWithImpl(this._self, this._then);

  final _HealthNuggetEntity _self;
  final $Res Function(_HealthNuggetEntity) _then;

/// Create a copy of HealthNuggetEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? healthNugget = null,Object? likes = null,Object? downloads = null,Object? shares = null,Object? hasLiked = null,}) {
  return _then(_HealthNuggetEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,healthNugget: null == healthNugget ? _self.healthNugget : healthNugget // ignore: cast_nullable_to_non_nullable
as String,likes: null == likes ? _self.likes : likes // ignore: cast_nullable_to_non_nullable
as int,downloads: null == downloads ? _self.downloads : downloads // ignore: cast_nullable_to_non_nullable
as int,shares: null == shares ? _self.shares : shares // ignore: cast_nullable_to_non_nullable
as int,hasLiked: null == hasLiked ? _self.hasLiked : hasLiked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
