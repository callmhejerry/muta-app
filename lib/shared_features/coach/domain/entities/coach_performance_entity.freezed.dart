// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coach_performance_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CoachPerformanceEntity {

 Map<String, num> get thisWeek; Map<String, num> get lastWeek;
/// Create a copy of CoachPerformanceEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoachPerformanceEntityCopyWith<CoachPerformanceEntity> get copyWith => _$CoachPerformanceEntityCopyWithImpl<CoachPerformanceEntity>(this as CoachPerformanceEntity, _$identity);

  /// Serializes this CoachPerformanceEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CoachPerformanceEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoachPerformanceEntity&&const DeepCollectionEquality().equals(other.thisWeek, _this.thisWeek)&&const DeepCollectionEquality().equals(other.lastWeek, _this.lastWeek));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CoachPerformanceEntity;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.thisWeek),const DeepCollectionEquality().hash(_this.lastWeek));
}

@override
String toString() {
  final _this = this as CoachPerformanceEntity;
  return 'CoachPerformanceEntity(thisWeek: ${_this.thisWeek}, lastWeek: ${_this.lastWeek})';
}


}

/// @nodoc
abstract mixin class $CoachPerformanceEntityCopyWith<$Res>  {
  factory $CoachPerformanceEntityCopyWith(CoachPerformanceEntity value, $Res Function(CoachPerformanceEntity) _then) = _$CoachPerformanceEntityCopyWithImpl;
@useResult
$Res call({
 Map<String, num> thisWeek, Map<String, num> lastWeek
});




}
/// @nodoc
class _$CoachPerformanceEntityCopyWithImpl<$Res>
    implements $CoachPerformanceEntityCopyWith<$Res> {
  _$CoachPerformanceEntityCopyWithImpl(this._self, this._then);

  final CoachPerformanceEntity _self;
  final $Res Function(CoachPerformanceEntity) _then;

/// Create a copy of CoachPerformanceEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? thisWeek = null,Object? lastWeek = null,}) {
  return _then(CoachPerformanceEntity(
thisWeek: null == thisWeek ? _self.thisWeek : thisWeek // ignore: cast_nullable_to_non_nullable
as Map<String, num>,lastWeek: null == lastWeek ? _self.lastWeek : lastWeek // ignore: cast_nullable_to_non_nullable
as Map<String, num>,
  ));
}

}


/// Adds pattern-matching-related methods to [CoachPerformanceEntity].
extension CoachPerformanceEntityPatterns on CoachPerformanceEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoachPerformanceEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoachPerformanceEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoachPerformanceEntity value)  $default,){
final _that = this;
switch (_that) {
case _CoachPerformanceEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoachPerformanceEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CoachPerformanceEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, num> thisWeek,  Map<String, num> lastWeek)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoachPerformanceEntity() when $default != null:
return $default(_that.thisWeek,_that.lastWeek);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, num> thisWeek,  Map<String, num> lastWeek)  $default,) {final _that = this;
switch (_that) {
case _CoachPerformanceEntity():
return $default(_that.thisWeek,_that.lastWeek);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, num> thisWeek,  Map<String, num> lastWeek)?  $default,) {final _that = this;
switch (_that) {
case _CoachPerformanceEntity() when $default != null:
return $default(_that.thisWeek,_that.lastWeek);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CoachPerformanceEntity implements CoachPerformanceEntity {
  const _CoachPerformanceEntity({required  Map<String, num> thisWeek, required  Map<String, num> lastWeek}): _thisWeek = thisWeek,_lastWeek = lastWeek;
  factory _CoachPerformanceEntity.fromJson(Map<String, dynamic> json) => _$CoachPerformanceEntityFromJson(json);

 final  Map<String, num> _thisWeek;
@override Map<String, num> get thisWeek {
  if (_thisWeek is EqualUnmodifiableMapView) return _thisWeek;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_thisWeek);
}

 final  Map<String, num> _lastWeek;
@override Map<String, num> get lastWeek {
  if (_lastWeek is EqualUnmodifiableMapView) return _lastWeek;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_lastWeek);
}


/// Create a copy of CoachPerformanceEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoachPerformanceEntityCopyWith<_CoachPerformanceEntity> get copyWith => __$CoachPerformanceEntityCopyWithImpl<_CoachPerformanceEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CoachPerformanceEntityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachPerformanceEntity&&const DeepCollectionEquality().equals(other.thisWeek, _thisWeek)&&const DeepCollectionEquality().equals(other.lastWeek, _lastWeek));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_thisWeek),const DeepCollectionEquality().hash(_lastWeek));
}

@override
String toString() {
    return 'CoachPerformanceEntity(thisWeek: $thisWeek, lastWeek: $lastWeek)';
}


}

/// @nodoc
abstract mixin class _$CoachPerformanceEntityCopyWith<$Res> implements $CoachPerformanceEntityCopyWith<$Res> {
  factory _$CoachPerformanceEntityCopyWith(_CoachPerformanceEntity value, $Res Function(_CoachPerformanceEntity) _then) = __$CoachPerformanceEntityCopyWithImpl;
@override @useResult
$Res call({
 Map<String, num> thisWeek, Map<String, num> lastWeek
});




}
/// @nodoc
class __$CoachPerformanceEntityCopyWithImpl<$Res>
    implements _$CoachPerformanceEntityCopyWith<$Res> {
  __$CoachPerformanceEntityCopyWithImpl(this._self, this._then);

  final _CoachPerformanceEntity _self;
  final $Res Function(_CoachPerformanceEntity) _then;

/// Create a copy of CoachPerformanceEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? thisWeek = null,Object? lastWeek = null,}) {
  return _then(_CoachPerformanceEntity(
thisWeek: null == thisWeek ? _self._thisWeek : thisWeek // ignore: cast_nullable_to_non_nullable
as Map<String, num>,lastWeek: null == lastWeek ? _self._lastWeek : lastWeek // ignore: cast_nullable_to_non_nullable
as Map<String, num>,
  ));
}


}

// dart format on
