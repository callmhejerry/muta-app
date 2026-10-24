// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coach_guidance_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CoachGuidanceResponse {

@JsonKey(name: '_id') String get id; String get text; String get createdAt; String get updatedAt; String get status;
/// Create a copy of CoachGuidanceResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoachGuidanceResponseCopyWith<CoachGuidanceResponse> get copyWith => _$CoachGuidanceResponseCopyWithImpl<CoachGuidanceResponse>(this as CoachGuidanceResponse, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CoachGuidanceResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoachGuidanceResponse&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CoachGuidanceResponse;
  return Object.hash(runtimeType,_this.id,_this.text,_this.createdAt,_this.updatedAt,_this.status);
}

@override
String toString() {
  final _this = this as CoachGuidanceResponse;
  return 'CoachGuidanceResponse(id: ${_this.id}, text: ${_this.text}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $CoachGuidanceResponseCopyWith<$Res>  {
  factory $CoachGuidanceResponseCopyWith(CoachGuidanceResponse value, $Res Function(CoachGuidanceResponse) _then) = _$CoachGuidanceResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '_id') String id, String text, String createdAt, String updatedAt, String status
});




}
/// @nodoc
class _$CoachGuidanceResponseCopyWithImpl<$Res>
    implements $CoachGuidanceResponseCopyWith<$Res> {
  _$CoachGuidanceResponseCopyWithImpl(this._self, this._then);

  final CoachGuidanceResponse _self;
  final $Res Function(CoachGuidanceResponse) _then;

/// Create a copy of CoachGuidanceResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? text = null,Object? createdAt = null,Object? updatedAt = null,Object? status = null,}) {
  return _then(CoachGuidanceResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CoachGuidanceResponse].
extension CoachGuidanceResponsePatterns on CoachGuidanceResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoachGuidanceResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoachGuidanceResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoachGuidanceResponse value)  $default,){
final _that = this;
switch (_that) {
case _CoachGuidanceResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoachGuidanceResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CoachGuidanceResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id,  String text,  String createdAt,  String updatedAt,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoachGuidanceResponse() when $default != null:
return $default(_that.id,_that.text,_that.createdAt,_that.updatedAt,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id,  String text,  String createdAt,  String updatedAt,  String status)  $default,) {final _that = this;
switch (_that) {
case _CoachGuidanceResponse():
return $default(_that.id,_that.text,_that.createdAt,_that.updatedAt,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '_id')  String id,  String text,  String createdAt,  String updatedAt,  String status)?  $default,) {final _that = this;
switch (_that) {
case _CoachGuidanceResponse() when $default != null:
return $default(_that.id,_that.text,_that.createdAt,_that.updatedAt,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _CoachGuidanceResponse extends CoachGuidanceResponse {
  const _CoachGuidanceResponse({@JsonKey(name: '_id') required this.id, required this.text, required this.createdAt, required this.updatedAt, required this.status}): super._();
  factory _CoachGuidanceResponse.fromJson(Map<String, dynamic> json) => _$CoachGuidanceResponseFromJson(json);

@override@JsonKey(name: '_id') final  String id;
@override final  String text;
@override final  String createdAt;
@override final  String updatedAt;
@override final  String status;

/// Create a copy of CoachGuidanceResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoachGuidanceResponseCopyWith<_CoachGuidanceResponse> get copyWith => __$CoachGuidanceResponseCopyWithImpl<_CoachGuidanceResponse>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachGuidanceResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,text,createdAt,updatedAt,status);
}

@override
String toString() {
    return 'CoachGuidanceResponse(id: $id, text: $text, createdAt: $createdAt, updatedAt: $updatedAt, status: $status)';
}


}

/// @nodoc
abstract mixin class _$CoachGuidanceResponseCopyWith<$Res> implements $CoachGuidanceResponseCopyWith<$Res> {
  factory _$CoachGuidanceResponseCopyWith(_CoachGuidanceResponse value, $Res Function(_CoachGuidanceResponse) _then) = __$CoachGuidanceResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '_id') String id, String text, String createdAt, String updatedAt, String status
});




}
/// @nodoc
class __$CoachGuidanceResponseCopyWithImpl<$Res>
    implements _$CoachGuidanceResponseCopyWith<$Res> {
  __$CoachGuidanceResponseCopyWithImpl(this._self, this._then);

  final _CoachGuidanceResponse _self;
  final $Res Function(_CoachGuidanceResponse) _then;

/// Create a copy of CoachGuidanceResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? text = null,Object? createdAt = null,Object? updatedAt = null,Object? status = null,}) {
  return _then(_CoachGuidanceResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
