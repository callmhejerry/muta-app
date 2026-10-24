// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ImageEntity {

 String? get imageUrl; String? get publicId;
/// Create a copy of ImageEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageEntityCopyWith<ImageEntity> get copyWith => _$ImageEntityCopyWithImpl<ImageEntity>(this as ImageEntity, _$identity);

  /// Serializes this ImageEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImageEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageEntity&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.publicId, _this.publicId) || other.publicId == _this.publicId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImageEntity;
  return Object.hash(runtimeType,_this.imageUrl,_this.publicId);
}

@override
String toString() {
  final _this = this as ImageEntity;
  return 'ImageEntity(imageUrl: ${_this.imageUrl}, publicId: ${_this.publicId})';
}


}

/// @nodoc
abstract mixin class $ImageEntityCopyWith<$Res>  {
  factory $ImageEntityCopyWith(ImageEntity value, $Res Function(ImageEntity) _then) = _$ImageEntityCopyWithImpl;
@useResult
$Res call({
 String? imageUrl, String? publicId
});




}
/// @nodoc
class _$ImageEntityCopyWithImpl<$Res>
    implements $ImageEntityCopyWith<$Res> {
  _$ImageEntityCopyWithImpl(this._self, this._then);

  final ImageEntity _self;
  final $Res Function(ImageEntity) _then;

/// Create a copy of ImageEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? imageUrl = freezed,Object? publicId = freezed,}) {
  return _then(ImageEntity(
imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,publicId: freezed == publicId ? _self.publicId : publicId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ImageEntity].
extension ImageEntityPatterns on ImageEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImageEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImageEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImageEntity value)  $default,){
final _that = this;
switch (_that) {
case _ImageEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImageEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ImageEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? imageUrl,  String? publicId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImageEntity() when $default != null:
return $default(_that.imageUrl,_that.publicId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? imageUrl,  String? publicId)  $default,) {final _that = this;
switch (_that) {
case _ImageEntity():
return $default(_that.imageUrl,_that.publicId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? imageUrl,  String? publicId)?  $default,) {final _that = this;
switch (_that) {
case _ImageEntity() when $default != null:
return $default(_that.imageUrl,_that.publicId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImageEntity implements ImageEntity {
  const _ImageEntity({this.imageUrl, this.publicId});
  factory _ImageEntity.fromJson(Map<String, dynamic> json) => _$ImageEntityFromJson(json);

@override final  String? imageUrl;
@override final  String? publicId;

/// Create a copy of ImageEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImageEntityCopyWith<_ImageEntity> get copyWith => __$ImageEntityCopyWithImpl<_ImageEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImageEntityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImageEntity&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.publicId, publicId) || other.publicId == publicId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,imageUrl,publicId);
}

@override
String toString() {
    return 'ImageEntity(imageUrl: $imageUrl, publicId: $publicId)';
}


}

/// @nodoc
abstract mixin class _$ImageEntityCopyWith<$Res> implements $ImageEntityCopyWith<$Res> {
  factory _$ImageEntityCopyWith(_ImageEntity value, $Res Function(_ImageEntity) _then) = __$ImageEntityCopyWithImpl;
@override @useResult
$Res call({
 String? imageUrl, String? publicId
});




}
/// @nodoc
class __$ImageEntityCopyWithImpl<$Res>
    implements _$ImageEntityCopyWith<$Res> {
  __$ImageEntityCopyWithImpl(this._self, this._then);

  final _ImageEntity _self;
  final $Res Function(_ImageEntity) _then;

/// Create a copy of ImageEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? imageUrl = freezed,Object? publicId = freezed,}) {
  return _then(_ImageEntity(
imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,publicId: freezed == publicId ? _self.publicId : publicId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$UserEntity {

 String get id; String? get firstName; String? get lastName; String? get phoneNumber; String get email; ImageEntity? get image; bool get isVerified; bool get isRegistrationComplete; UserType get userType; ProfileEntity get profileEntity; SignInMethod get signInMethod;
/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserEntityCopyWith<UserEntity> get copyWith => _$UserEntityCopyWithImpl<UserEntity>(this as UserEntity, _$identity);

  /// Serializes this UserEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.phoneNumber, _this.phoneNumber) || other.phoneNumber == _this.phoneNumber)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.isVerified, _this.isVerified) || other.isVerified == _this.isVerified)&&(identical(other.isRegistrationComplete, _this.isRegistrationComplete) || other.isRegistrationComplete == _this.isRegistrationComplete)&&(identical(other.userType, _this.userType) || other.userType == _this.userType)&&(identical(other.profileEntity, _this.profileEntity) || other.profileEntity == _this.profileEntity)&&(identical(other.signInMethod, _this.signInMethod) || other.signInMethod == _this.signInMethod));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserEntity;
  return Object.hash(runtimeType,_this.id,_this.firstName,_this.lastName,_this.phoneNumber,_this.email,_this.image,_this.isVerified,_this.isRegistrationComplete,_this.userType,_this.profileEntity,_this.signInMethod);
}

@override
String toString() {
  final _this = this as UserEntity;
  return 'UserEntity(id: ${_this.id}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, phoneNumber: ${_this.phoneNumber}, email: ${_this.email}, image: ${_this.image}, isVerified: ${_this.isVerified}, isRegistrationComplete: ${_this.isRegistrationComplete}, userType: ${_this.userType}, profileEntity: ${_this.profileEntity}, signInMethod: ${_this.signInMethod})';
}


}

/// @nodoc
abstract mixin class $UserEntityCopyWith<$Res>  {
  factory $UserEntityCopyWith(UserEntity value, $Res Function(UserEntity) _then) = _$UserEntityCopyWithImpl;
@useResult
$Res call({
 String id, String? firstName, String? lastName, String? phoneNumber, String email, ImageEntity? image, bool isVerified, bool isRegistrationComplete, UserType userType, ProfileEntity profileEntity, SignInMethod signInMethod
});


$ImageEntityCopyWith<$Res>? get image;$ProfileEntityCopyWith<$Res> get profileEntity;

}
/// @nodoc
class _$UserEntityCopyWithImpl<$Res>
    implements $UserEntityCopyWith<$Res> {
  _$UserEntityCopyWithImpl(this._self, this._then);

  final UserEntity _self;
  final $Res Function(UserEntity) _then;

/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? firstName = freezed,Object? lastName = freezed,Object? phoneNumber = freezed,Object? email = null,Object? image = freezed,Object? isVerified = null,Object? isRegistrationComplete = null,Object? userType = null,Object? profileEntity = null,Object? signInMethod = null,}) {
  return _then(UserEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,phoneNumber: freezed == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String?,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ImageEntity?,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,isRegistrationComplete: null == isRegistrationComplete ? _self.isRegistrationComplete : isRegistrationComplete // ignore: cast_nullable_to_non_nullable
as bool,userType: null == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as UserType,profileEntity: null == profileEntity ? _self.profileEntity : profileEntity // ignore: cast_nullable_to_non_nullable
as ProfileEntity,signInMethod: null == signInMethod ? _self.signInMethod : signInMethod // ignore: cast_nullable_to_non_nullable
as SignInMethod,
  ));
}
/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageEntityCopyWith<$Res>? get image {
    if (_self.image == null) {
    return null;
  }

  return $ImageEntityCopyWith<$Res>(_self.image!, (value) {
    return _then(_self.copyWith(image: value));
  });
}/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileEntityCopyWith<$Res> get profileEntity {
  
  return $ProfileEntityCopyWith<$Res>(_self.profileEntity, (value) {
    return _then(_self.copyWith(profileEntity: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserEntity].
extension UserEntityPatterns on UserEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserEntity value)  $default,){
final _that = this;
switch (_that) {
case _UserEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserEntity value)?  $default,){
final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? firstName,  String? lastName,  String? phoneNumber,  String email,  ImageEntity? image,  bool isVerified,  bool isRegistrationComplete,  UserType userType,  ProfileEntity profileEntity,  SignInMethod signInMethod)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.phoneNumber,_that.email,_that.image,_that.isVerified,_that.isRegistrationComplete,_that.userType,_that.profileEntity,_that.signInMethod);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? firstName,  String? lastName,  String? phoneNumber,  String email,  ImageEntity? image,  bool isVerified,  bool isRegistrationComplete,  UserType userType,  ProfileEntity profileEntity,  SignInMethod signInMethod)  $default,) {final _that = this;
switch (_that) {
case _UserEntity():
return $default(_that.id,_that.firstName,_that.lastName,_that.phoneNumber,_that.email,_that.image,_that.isVerified,_that.isRegistrationComplete,_that.userType,_that.profileEntity,_that.signInMethod);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? firstName,  String? lastName,  String? phoneNumber,  String email,  ImageEntity? image,  bool isVerified,  bool isRegistrationComplete,  UserType userType,  ProfileEntity profileEntity,  SignInMethod signInMethod)?  $default,) {final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.phoneNumber,_that.email,_that.image,_that.isVerified,_that.isRegistrationComplete,_that.userType,_that.profileEntity,_that.signInMethod);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserEntity extends UserEntity {
  const _UserEntity({required this.id, this.firstName, this.lastName, this.phoneNumber, required this.email, this.image, required this.isVerified, required this.isRegistrationComplete, required this.userType, required this.profileEntity, this.signInMethod = SignInMethod.emailAndPassword}): super._();
  factory _UserEntity.fromJson(Map<String, dynamic> json) => _$UserEntityFromJson(json);

@override final  String id;
@override final  String? firstName;
@override final  String? lastName;
@override final  String? phoneNumber;
@override final  String email;
@override final  ImageEntity? image;
@override final  bool isVerified;
@override final  bool isRegistrationComplete;
@override final  UserType userType;
@override final  ProfileEntity profileEntity;
@override@JsonKey() final  SignInMethod signInMethod;

/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserEntityCopyWith<_UserEntity> get copyWith => __$UserEntityCopyWithImpl<_UserEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserEntityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.email, email) || other.email == email)&&(identical(other.image, image) || other.image == image)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.isRegistrationComplete, isRegistrationComplete) || other.isRegistrationComplete == isRegistrationComplete)&&(identical(other.userType, userType) || other.userType == userType)&&(identical(other.profileEntity, profileEntity) || other.profileEntity == profileEntity)&&(identical(other.signInMethod, signInMethod) || other.signInMethod == signInMethod));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,firstName,lastName,phoneNumber,email,image,isVerified,isRegistrationComplete,userType,profileEntity,signInMethod);
}

@override
String toString() {
    return 'UserEntity(id: $id, firstName: $firstName, lastName: $lastName, phoneNumber: $phoneNumber, email: $email, image: $image, isVerified: $isVerified, isRegistrationComplete: $isRegistrationComplete, userType: $userType, profileEntity: $profileEntity, signInMethod: $signInMethod)';
}


}

/// @nodoc
abstract mixin class _$UserEntityCopyWith<$Res> implements $UserEntityCopyWith<$Res> {
  factory _$UserEntityCopyWith(_UserEntity value, $Res Function(_UserEntity) _then) = __$UserEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String? firstName, String? lastName, String? phoneNumber, String email, ImageEntity? image, bool isVerified, bool isRegistrationComplete, UserType userType, ProfileEntity profileEntity, SignInMethod signInMethod
});


@override $ImageEntityCopyWith<$Res>? get image;@override $ProfileEntityCopyWith<$Res> get profileEntity;

}
/// @nodoc
class __$UserEntityCopyWithImpl<$Res>
    implements _$UserEntityCopyWith<$Res> {
  __$UserEntityCopyWithImpl(this._self, this._then);

  final _UserEntity _self;
  final $Res Function(_UserEntity) _then;

/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? firstName = freezed,Object? lastName = freezed,Object? phoneNumber = freezed,Object? email = null,Object? image = freezed,Object? isVerified = null,Object? isRegistrationComplete = null,Object? userType = null,Object? profileEntity = null,Object? signInMethod = null,}) {
  return _then(_UserEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,phoneNumber: freezed == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String?,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ImageEntity?,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,isRegistrationComplete: null == isRegistrationComplete ? _self.isRegistrationComplete : isRegistrationComplete // ignore: cast_nullable_to_non_nullable
as bool,userType: null == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as UserType,profileEntity: null == profileEntity ? _self.profileEntity : profileEntity // ignore: cast_nullable_to_non_nullable
as ProfileEntity,signInMethod: null == signInMethod ? _self.signInMethod : signInMethod // ignore: cast_nullable_to_non_nullable
as SignInMethod,
  ));
}

/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageEntityCopyWith<$Res>? get image {
    if (_self.image == null) {
    return null;
  }

  return $ImageEntityCopyWith<$Res>(_self.image!, (value) {
    return _then(_self.copyWith(image: value));
  });
}/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileEntityCopyWith<$Res> get profileEntity {
  
  return $ProfileEntityCopyWith<$Res>(_self.profileEntity, (value) {
    return _then(_self.copyWith(profileEntity: value));
  });
}
}

// dart format on
