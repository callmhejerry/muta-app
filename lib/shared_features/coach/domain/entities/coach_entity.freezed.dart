// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coach_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CoachEntity {

 String get id; String get firstName; String get lastName; String get location; String get gender; String? get image; List<String> get specialties; int get yoe; bool get isVerified;
/// Create a copy of CoachEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoachEntityCopyWith<CoachEntity> get copyWith => _$CoachEntityCopyWithImpl<CoachEntity>(this as CoachEntity, _$identity);

  /// Serializes this CoachEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CoachEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoachEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.gender, _this.gender) || other.gender == _this.gender)&&(identical(other.image, _this.image) || other.image == _this.image)&&const DeepCollectionEquality().equals(other.specialties, _this.specialties)&&(identical(other.yoe, _this.yoe) || other.yoe == _this.yoe)&&(identical(other.isVerified, _this.isVerified) || other.isVerified == _this.isVerified));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CoachEntity;
  return Object.hash(runtimeType,_this.id,_this.firstName,_this.lastName,_this.location,_this.gender,_this.image,const DeepCollectionEquality().hash(_this.specialties),_this.yoe,_this.isVerified);
}

@override
String toString() {
  final _this = this as CoachEntity;
  return 'CoachEntity(id: ${_this.id}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, location: ${_this.location}, gender: ${_this.gender}, image: ${_this.image}, specialties: ${_this.specialties}, yoe: ${_this.yoe}, isVerified: ${_this.isVerified})';
}


}

/// @nodoc
abstract mixin class $CoachEntityCopyWith<$Res>  {
  factory $CoachEntityCopyWith(CoachEntity value, $Res Function(CoachEntity) _then) = _$CoachEntityCopyWithImpl;
@useResult
$Res call({
 String id, String firstName, String lastName, String location, String gender, String? image, List<String> specialties, int yoe, bool isVerified
});




}
/// @nodoc
class _$CoachEntityCopyWithImpl<$Res>
    implements $CoachEntityCopyWith<$Res> {
  _$CoachEntityCopyWithImpl(this._self, this._then);

  final CoachEntity _self;
  final $Res Function(CoachEntity) _then;

/// Create a copy of CoachEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? firstName = null,Object? lastName = null,Object? location = null,Object? gender = null,Object? image = freezed,Object? specialties = null,Object? yoe = null,Object? isVerified = null,}) {
  return _then(CoachEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,specialties: null == specialties ? _self.specialties : specialties // ignore: cast_nullable_to_non_nullable
as List<String>,yoe: null == yoe ? _self.yoe : yoe // ignore: cast_nullable_to_non_nullable
as int,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CoachEntity].
extension CoachEntityPatterns on CoachEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoachEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoachEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoachEntity value)  $default,){
final _that = this;
switch (_that) {
case _CoachEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoachEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CoachEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String firstName,  String lastName,  String location,  String gender,  String? image,  List<String> specialties,  int yoe,  bool isVerified)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoachEntity() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.location,_that.gender,_that.image,_that.specialties,_that.yoe,_that.isVerified);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String firstName,  String lastName,  String location,  String gender,  String? image,  List<String> specialties,  int yoe,  bool isVerified)  $default,) {final _that = this;
switch (_that) {
case _CoachEntity():
return $default(_that.id,_that.firstName,_that.lastName,_that.location,_that.gender,_that.image,_that.specialties,_that.yoe,_that.isVerified);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String firstName,  String lastName,  String location,  String gender,  String? image,  List<String> specialties,  int yoe,  bool isVerified)?  $default,) {final _that = this;
switch (_that) {
case _CoachEntity() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.location,_that.gender,_that.image,_that.specialties,_that.yoe,_that.isVerified);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CoachEntity implements CoachEntity {
  const _CoachEntity({required this.id, required this.firstName, required this.lastName, required this.location, required this.gender, this.image, required  List<String> specialties, required this.yoe, required this.isVerified}): _specialties = specialties;
  factory _CoachEntity.fromJson(Map<String, dynamic> json) => _$CoachEntityFromJson(json);

@override final  String id;
@override final  String firstName;
@override final  String lastName;
@override final  String location;
@override final  String gender;
@override final  String? image;
 final  List<String> _specialties;
@override List<String> get specialties {
  if (_specialties is EqualUnmodifiableListView) return _specialties;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_specialties);
}

@override final  int yoe;
@override final  bool isVerified;

/// Create a copy of CoachEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoachEntityCopyWith<_CoachEntity> get copyWith => __$CoachEntityCopyWithImpl<_CoachEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CoachEntityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.location, location) || other.location == location)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.image, image) || other.image == image)&&const DeepCollectionEquality().equals(other.specialties, _specialties)&&(identical(other.yoe, yoe) || other.yoe == yoe)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,firstName,lastName,location,gender,image,const DeepCollectionEquality().hash(_specialties),yoe,isVerified);
}

@override
String toString() {
    return 'CoachEntity(id: $id, firstName: $firstName, lastName: $lastName, location: $location, gender: $gender, image: $image, specialties: $specialties, yoe: $yoe, isVerified: $isVerified)';
}


}

/// @nodoc
abstract mixin class _$CoachEntityCopyWith<$Res> implements $CoachEntityCopyWith<$Res> {
  factory _$CoachEntityCopyWith(_CoachEntity value, $Res Function(_CoachEntity) _then) = __$CoachEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String firstName, String lastName, String location, String gender, String? image, List<String> specialties, int yoe, bool isVerified
});




}
/// @nodoc
class __$CoachEntityCopyWithImpl<$Res>
    implements _$CoachEntityCopyWith<$Res> {
  __$CoachEntityCopyWithImpl(this._self, this._then);

  final _CoachEntity _self;
  final $Res Function(_CoachEntity) _then;

/// Create a copy of CoachEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? firstName = null,Object? lastName = null,Object? location = null,Object? gender = null,Object? image = freezed,Object? specialties = null,Object? yoe = null,Object? isVerified = null,}) {
  return _then(_CoachEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,specialties: null == specialties ? _self._specialties : specialties // ignore: cast_nullable_to_non_nullable
as List<String>,yoe: null == yoe ? _self.yoe : yoe // ignore: cast_nullable_to_non_nullable
as int,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
