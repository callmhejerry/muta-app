// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'diet_category_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DietCategoryEntity {

 String get title; String get id;
/// Create a copy of DietCategoryEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DietCategoryEntityCopyWith<DietCategoryEntity> get copyWith => _$DietCategoryEntityCopyWithImpl<DietCategoryEntity>(this as DietCategoryEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DietCategoryEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DietCategoryEntity&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as DietCategoryEntity;
  return Object.hash(runtimeType,_this.title,_this.id);
}

@override
String toString() {
  final _this = this as DietCategoryEntity;
  return 'DietCategoryEntity(title: ${_this.title}, id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $DietCategoryEntityCopyWith<$Res>  {
  factory $DietCategoryEntityCopyWith(DietCategoryEntity value, $Res Function(DietCategoryEntity) _then) = _$DietCategoryEntityCopyWithImpl;
@useResult
$Res call({
 String title, String id
});




}
/// @nodoc
class _$DietCategoryEntityCopyWithImpl<$Res>
    implements $DietCategoryEntityCopyWith<$Res> {
  _$DietCategoryEntityCopyWithImpl(this._self, this._then);

  final DietCategoryEntity _self;
  final $Res Function(DietCategoryEntity) _then;

/// Create a copy of DietCategoryEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? id = null,}) {
  return _then(DietCategoryEntity(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DietCategoryEntity].
extension DietCategoryEntityPatterns on DietCategoryEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DietCategoryEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DietCategoryEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DietCategoryEntity value)  $default,){
final _that = this;
switch (_that) {
case _DietCategoryEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DietCategoryEntity value)?  $default,){
final _that = this;
switch (_that) {
case _DietCategoryEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DietCategoryEntity() when $default != null:
return $default(_that.title,_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String id)  $default,) {final _that = this;
switch (_that) {
case _DietCategoryEntity():
return $default(_that.title,_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String id)?  $default,) {final _that = this;
switch (_that) {
case _DietCategoryEntity() when $default != null:
return $default(_that.title,_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _DietCategoryEntity implements DietCategoryEntity {
  const _DietCategoryEntity({required this.title, required this.id});
  

@override final  String title;
@override final  String id;

/// Create a copy of DietCategoryEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DietCategoryEntityCopyWith<_DietCategoryEntity> get copyWith => __$DietCategoryEntityCopyWithImpl<_DietCategoryEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DietCategoryEntity&&(identical(other.title, title) || other.title == title)&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,id);
}

@override
String toString() {
    return 'DietCategoryEntity(title: $title, id: $id)';
}


}

/// @nodoc
abstract mixin class _$DietCategoryEntityCopyWith<$Res> implements $DietCategoryEntityCopyWith<$Res> {
  factory _$DietCategoryEntityCopyWith(_DietCategoryEntity value, $Res Function(_DietCategoryEntity) _then) = __$DietCategoryEntityCopyWithImpl;
@override @useResult
$Res call({
 String title, String id
});




}
/// @nodoc
class __$DietCategoryEntityCopyWithImpl<$Res>
    implements _$DietCategoryEntityCopyWith<$Res> {
  __$DietCategoryEntityCopyWithImpl(this._self, this._then);

  final _DietCategoryEntity _self;
  final $Res Function(_DietCategoryEntity) _then;

/// Create a copy of DietCategoryEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? id = null,}) {
  return _then(_DietCategoryEntity(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
