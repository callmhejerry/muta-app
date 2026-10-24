// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coach_guidance_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CoachGuidanceEntity {

 String get id; String get text; CoachGuidanceStatus get status; DateTime get createdAt; String? get previousAction;
/// Create a copy of CoachGuidanceEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoachGuidanceEntityCopyWith<CoachGuidanceEntity> get copyWith => _$CoachGuidanceEntityCopyWithImpl<CoachGuidanceEntity>(this as CoachGuidanceEntity, _$identity);

  /// Serializes this CoachGuidanceEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CoachGuidanceEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoachGuidanceEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.previousAction, _this.previousAction) || other.previousAction == _this.previousAction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CoachGuidanceEntity;
  return Object.hash(runtimeType,_this.id,_this.text,_this.status,_this.createdAt,_this.previousAction);
}

@override
String toString() {
  final _this = this as CoachGuidanceEntity;
  return 'CoachGuidanceEntity(id: ${_this.id}, text: ${_this.text}, status: ${_this.status}, createdAt: ${_this.createdAt}, previousAction: ${_this.previousAction})';
}


}

/// @nodoc
abstract mixin class $CoachGuidanceEntityCopyWith<$Res>  {
  factory $CoachGuidanceEntityCopyWith(CoachGuidanceEntity value, $Res Function(CoachGuidanceEntity) _then) = _$CoachGuidanceEntityCopyWithImpl;
@useResult
$Res call({
 String id, String text, CoachGuidanceStatus status, DateTime createdAt, String? previousAction
});




}
/// @nodoc
class _$CoachGuidanceEntityCopyWithImpl<$Res>
    implements $CoachGuidanceEntityCopyWith<$Res> {
  _$CoachGuidanceEntityCopyWithImpl(this._self, this._then);

  final CoachGuidanceEntity _self;
  final $Res Function(CoachGuidanceEntity) _then;

/// Create a copy of CoachGuidanceEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? text = null,Object? status = null,Object? createdAt = null,Object? previousAction = freezed,}) {
  return _then(CoachGuidanceEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CoachGuidanceStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,previousAction: freezed == previousAction ? _self.previousAction : previousAction // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CoachGuidanceEntity].
extension CoachGuidanceEntityPatterns on CoachGuidanceEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoachGuidanceEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoachGuidanceEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoachGuidanceEntity value)  $default,){
final _that = this;
switch (_that) {
case _CoachGuidanceEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoachGuidanceEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CoachGuidanceEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String text,  CoachGuidanceStatus status,  DateTime createdAt,  String? previousAction)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoachGuidanceEntity() when $default != null:
return $default(_that.id,_that.text,_that.status,_that.createdAt,_that.previousAction);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String text,  CoachGuidanceStatus status,  DateTime createdAt,  String? previousAction)  $default,) {final _that = this;
switch (_that) {
case _CoachGuidanceEntity():
return $default(_that.id,_that.text,_that.status,_that.createdAt,_that.previousAction);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String text,  CoachGuidanceStatus status,  DateTime createdAt,  String? previousAction)?  $default,) {final _that = this;
switch (_that) {
case _CoachGuidanceEntity() when $default != null:
return $default(_that.id,_that.text,_that.status,_that.createdAt,_that.previousAction);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CoachGuidanceEntity implements CoachGuidanceEntity {
  const _CoachGuidanceEntity({required this.id, required this.text, required this.status, required this.createdAt, this.previousAction});
  factory _CoachGuidanceEntity.fromJson(Map<String, dynamic> json) => _$CoachGuidanceEntityFromJson(json);

@override final  String id;
@override final  String text;
@override final  CoachGuidanceStatus status;
@override final  DateTime createdAt;
@override final  String? previousAction;

/// Create a copy of CoachGuidanceEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoachGuidanceEntityCopyWith<_CoachGuidanceEntity> get copyWith => __$CoachGuidanceEntityCopyWithImpl<_CoachGuidanceEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CoachGuidanceEntityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachGuidanceEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.previousAction, previousAction) || other.previousAction == previousAction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,text,status,createdAt,previousAction);
}

@override
String toString() {
    return 'CoachGuidanceEntity(id: $id, text: $text, status: $status, createdAt: $createdAt, previousAction: $previousAction)';
}


}

/// @nodoc
abstract mixin class _$CoachGuidanceEntityCopyWith<$Res> implements $CoachGuidanceEntityCopyWith<$Res> {
  factory _$CoachGuidanceEntityCopyWith(_CoachGuidanceEntity value, $Res Function(_CoachGuidanceEntity) _then) = __$CoachGuidanceEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String text, CoachGuidanceStatus status, DateTime createdAt, String? previousAction
});




}
/// @nodoc
class __$CoachGuidanceEntityCopyWithImpl<$Res>
    implements _$CoachGuidanceEntityCopyWith<$Res> {
  __$CoachGuidanceEntityCopyWithImpl(this._self, this._then);

  final _CoachGuidanceEntity _self;
  final $Res Function(_CoachGuidanceEntity) _then;

/// Create a copy of CoachGuidanceEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? text = null,Object? status = null,Object? createdAt = null,Object? previousAction = freezed,}) {
  return _then(_CoachGuidanceEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CoachGuidanceStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,previousAction: freezed == previousAction ? _self.previousAction : previousAction // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
