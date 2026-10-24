// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workout_category_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WorkoutCategoryEntity {

 String get id; String get name; String get description; String? get image;
/// Create a copy of WorkoutCategoryEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkoutCategoryEntityCopyWith<WorkoutCategoryEntity> get copyWith => _$WorkoutCategoryEntityCopyWithImpl<WorkoutCategoryEntity>(this as WorkoutCategoryEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WorkoutCategoryEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkoutCategoryEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.image, _this.image) || other.image == _this.image));
}


@override
int get hashCode {
  final _this = this as WorkoutCategoryEntity;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.image);
}

@override
String toString() {
  final _this = this as WorkoutCategoryEntity;
  return 'WorkoutCategoryEntity(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, image: ${_this.image})';
}


}

/// @nodoc
abstract mixin class $WorkoutCategoryEntityCopyWith<$Res>  {
  factory $WorkoutCategoryEntityCopyWith(WorkoutCategoryEntity value, $Res Function(WorkoutCategoryEntity) _then) = _$WorkoutCategoryEntityCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, String? image
});




}
/// @nodoc
class _$WorkoutCategoryEntityCopyWithImpl<$Res>
    implements $WorkoutCategoryEntityCopyWith<$Res> {
  _$WorkoutCategoryEntityCopyWithImpl(this._self, this._then);

  final WorkoutCategoryEntity _self;
  final $Res Function(WorkoutCategoryEntity) _then;

/// Create a copy of WorkoutCategoryEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? image = freezed,}) {
  return _then(WorkoutCategoryEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkoutCategoryEntity].
extension WorkoutCategoryEntityPatterns on WorkoutCategoryEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkoutCategoryEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkoutCategoryEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkoutCategoryEntity value)  $default,){
final _that = this;
switch (_that) {
case _WorkoutCategoryEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkoutCategoryEntity value)?  $default,){
final _that = this;
switch (_that) {
case _WorkoutCategoryEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String? image)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkoutCategoryEntity() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.image);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String? image)  $default,) {final _that = this;
switch (_that) {
case _WorkoutCategoryEntity():
return $default(_that.id,_that.name,_that.description,_that.image);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  String? image)?  $default,) {final _that = this;
switch (_that) {
case _WorkoutCategoryEntity() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.image);case _:
  return null;

}
}

}

/// @nodoc


class _WorkoutCategoryEntity extends WorkoutCategoryEntity {
  const _WorkoutCategoryEntity({required this.id, required this.name, required this.description, required this.image}): super._();
  

@override final  String id;
@override final  String name;
@override final  String description;
@override final  String? image;

/// Create a copy of WorkoutCategoryEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkoutCategoryEntityCopyWith<_WorkoutCategoryEntity> get copyWith => __$WorkoutCategoryEntityCopyWithImpl<_WorkoutCategoryEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkoutCategoryEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.image, image) || other.image == image));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,image);
}

@override
String toString() {
    return 'WorkoutCategoryEntity(id: $id, name: $name, description: $description, image: $image)';
}


}

/// @nodoc
abstract mixin class _$WorkoutCategoryEntityCopyWith<$Res> implements $WorkoutCategoryEntityCopyWith<$Res> {
  factory _$WorkoutCategoryEntityCopyWith(_WorkoutCategoryEntity value, $Res Function(_WorkoutCategoryEntity) _then) = __$WorkoutCategoryEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, String? image
});




}
/// @nodoc
class __$WorkoutCategoryEntityCopyWithImpl<$Res>
    implements _$WorkoutCategoryEntityCopyWith<$Res> {
  __$WorkoutCategoryEntityCopyWithImpl(this._self, this._then);

  final _WorkoutCategoryEntity _self;
  final $Res Function(_WorkoutCategoryEntity) _then;

/// Create a copy of WorkoutCategoryEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? image = freezed,}) {
  return _then(_WorkoutCategoryEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
