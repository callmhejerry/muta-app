// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'diet_category_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DietCategoryResponseDto {

@JsonKey(name: '_id', defaultValue: '') String get id;@JsonKey(defaultValue: '') String get title;
/// Create a copy of DietCategoryResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DietCategoryResponseDtoCopyWith<DietCategoryResponseDto> get copyWith => _$DietCategoryResponseDtoCopyWithImpl<DietCategoryResponseDto>(this as DietCategoryResponseDto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DietCategoryResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DietCategoryResponseDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DietCategoryResponseDto;
  return Object.hash(runtimeType,_this.id,_this.title);
}

@override
String toString() {
  final _this = this as DietCategoryResponseDto;
  return 'DietCategoryResponseDto(id: ${_this.id}, title: ${_this.title})';
}


}

/// @nodoc
abstract mixin class $DietCategoryResponseDtoCopyWith<$Res>  {
  factory $DietCategoryResponseDtoCopyWith(DietCategoryResponseDto value, $Res Function(DietCategoryResponseDto) _then) = _$DietCategoryResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '_id', defaultValue: '') String id,@JsonKey(defaultValue: '') String title
});




}
/// @nodoc
class _$DietCategoryResponseDtoCopyWithImpl<$Res>
    implements $DietCategoryResponseDtoCopyWith<$Res> {
  _$DietCategoryResponseDtoCopyWithImpl(this._self, this._then);

  final DietCategoryResponseDto _self;
  final $Res Function(DietCategoryResponseDto) _then;

/// Create a copy of DietCategoryResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,}) {
  return _then(DietCategoryResponseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DietCategoryResponseDto].
extension DietCategoryResponseDtoPatterns on DietCategoryResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DietCategoryResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DietCategoryResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DietCategoryResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _DietCategoryResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DietCategoryResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _DietCategoryResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '_id', defaultValue: '')  String id, @JsonKey(defaultValue: '')  String title)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DietCategoryResponseDto() when $default != null:
return $default(_that.id,_that.title);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '_id', defaultValue: '')  String id, @JsonKey(defaultValue: '')  String title)  $default,) {final _that = this;
switch (_that) {
case _DietCategoryResponseDto():
return $default(_that.id,_that.title);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '_id', defaultValue: '')  String id, @JsonKey(defaultValue: '')  String title)?  $default,) {final _that = this;
switch (_that) {
case _DietCategoryResponseDto() when $default != null:
return $default(_that.id,_that.title);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _DietCategoryResponseDto extends DietCategoryResponseDto {
  const _DietCategoryResponseDto({@JsonKey(name: '_id', defaultValue: '') required this.id, @JsonKey(defaultValue: '') required this.title}): super._();
  factory _DietCategoryResponseDto.fromJson(Map<String, dynamic> json) => _$DietCategoryResponseDtoFromJson(json);

@override@JsonKey(name: '_id', defaultValue: '') final  String id;
@override@JsonKey(defaultValue: '') final  String title;

/// Create a copy of DietCategoryResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DietCategoryResponseDtoCopyWith<_DietCategoryResponseDto> get copyWith => __$DietCategoryResponseDtoCopyWithImpl<_DietCategoryResponseDto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DietCategoryResponseDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title);
}

@override
String toString() {
    return 'DietCategoryResponseDto(id: $id, title: $title)';
}


}

/// @nodoc
abstract mixin class _$DietCategoryResponseDtoCopyWith<$Res> implements $DietCategoryResponseDtoCopyWith<$Res> {
  factory _$DietCategoryResponseDtoCopyWith(_DietCategoryResponseDto value, $Res Function(_DietCategoryResponseDto) _then) = __$DietCategoryResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '_id', defaultValue: '') String id,@JsonKey(defaultValue: '') String title
});




}
/// @nodoc
class __$DietCategoryResponseDtoCopyWithImpl<$Res>
    implements _$DietCategoryResponseDtoCopyWith<$Res> {
  __$DietCategoryResponseDtoCopyWithImpl(this._self, this._then);

  final _DietCategoryResponseDto _self;
  final $Res Function(_DietCategoryResponseDto) _then;

/// Create a copy of DietCategoryResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,}) {
  return _then(_DietCategoryResponseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
