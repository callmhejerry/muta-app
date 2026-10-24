// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'call_user_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CallUserEntity {

 String get userId; String get userName; String? get imageUrl;
/// Create a copy of CallUserEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallUserEntityCopyWith<CallUserEntity> get copyWith => _$CallUserEntityCopyWithImpl<CallUserEntity>(this as CallUserEntity, _$identity);

  /// Serializes this CallUserEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CallUserEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallUserEntity&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.userName, _this.userName) || other.userName == _this.userName)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CallUserEntity;
  return Object.hash(runtimeType,_this.userId,_this.userName,_this.imageUrl);
}

@override
String toString() {
  final _this = this as CallUserEntity;
  return 'CallUserEntity(userId: ${_this.userId}, userName: ${_this.userName}, imageUrl: ${_this.imageUrl})';
}


}

/// @nodoc
abstract mixin class $CallUserEntityCopyWith<$Res>  {
  factory $CallUserEntityCopyWith(CallUserEntity value, $Res Function(CallUserEntity) _then) = _$CallUserEntityCopyWithImpl;
@useResult
$Res call({
 String userId, String userName, String? imageUrl
});




}
/// @nodoc
class _$CallUserEntityCopyWithImpl<$Res>
    implements $CallUserEntityCopyWith<$Res> {
  _$CallUserEntityCopyWithImpl(this._self, this._then);

  final CallUserEntity _self;
  final $Res Function(CallUserEntity) _then;

/// Create a copy of CallUserEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? userName = null,Object? imageUrl = freezed,}) {
  return _then(CallUserEntity(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CallUserEntity].
extension CallUserEntityPatterns on CallUserEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CallUserEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CallUserEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CallUserEntity value)  $default,){
final _that = this;
switch (_that) {
case _CallUserEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CallUserEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CallUserEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  String userName,  String? imageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CallUserEntity() when $default != null:
return $default(_that.userId,_that.userName,_that.imageUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  String userName,  String? imageUrl)  $default,) {final _that = this;
switch (_that) {
case _CallUserEntity():
return $default(_that.userId,_that.userName,_that.imageUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  String userName,  String? imageUrl)?  $default,) {final _that = this;
switch (_that) {
case _CallUserEntity() when $default != null:
return $default(_that.userId,_that.userName,_that.imageUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CallUserEntity implements CallUserEntity {
  const _CallUserEntity({required this.userId, required this.userName, this.imageUrl});
  factory _CallUserEntity.fromJson(Map<String, dynamic> json) => _$CallUserEntityFromJson(json);

@override final  String userId;
@override final  String userName;
@override final  String? imageUrl;

/// Create a copy of CallUserEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CallUserEntityCopyWith<_CallUserEntity> get copyWith => __$CallUserEntityCopyWithImpl<_CallUserEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CallUserEntityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallUserEntity&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,userId,userName,imageUrl);
}

@override
String toString() {
    return 'CallUserEntity(userId: $userId, userName: $userName, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class _$CallUserEntityCopyWith<$Res> implements $CallUserEntityCopyWith<$Res> {
  factory _$CallUserEntityCopyWith(_CallUserEntity value, $Res Function(_CallUserEntity) _then) = __$CallUserEntityCopyWithImpl;
@override @useResult
$Res call({
 String userId, String userName, String? imageUrl
});




}
/// @nodoc
class __$CallUserEntityCopyWithImpl<$Res>
    implements _$CallUserEntityCopyWith<$Res> {
  __$CallUserEntityCopyWithImpl(this._self, this._then);

  final _CallUserEntity _self;
  final $Res Function(_CallUserEntity) _then;

/// Create a copy of CallUserEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? userName = null,Object? imageUrl = freezed,}) {
  return _then(_CallUserEntity(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
