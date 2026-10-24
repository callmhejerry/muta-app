// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ImageResponseDto {

 String? get imageUrl; String? get publicId;
/// Create a copy of ImageResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageResponseDtoCopyWith<ImageResponseDto> get copyWith => _$ImageResponseDtoCopyWithImpl<ImageResponseDto>(this as ImageResponseDto, _$identity);

  /// Serializes this ImageResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImageResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageResponseDto&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.publicId, _this.publicId) || other.publicId == _this.publicId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImageResponseDto;
  return Object.hash(runtimeType,_this.imageUrl,_this.publicId);
}

@override
String toString() {
  final _this = this as ImageResponseDto;
  return 'ImageResponseDto(imageUrl: ${_this.imageUrl}, publicId: ${_this.publicId})';
}


}

/// @nodoc
abstract mixin class $ImageResponseDtoCopyWith<$Res>  {
  factory $ImageResponseDtoCopyWith(ImageResponseDto value, $Res Function(ImageResponseDto) _then) = _$ImageResponseDtoCopyWithImpl;
@useResult
$Res call({
 String? imageUrl, String? publicId
});




}
/// @nodoc
class _$ImageResponseDtoCopyWithImpl<$Res>
    implements $ImageResponseDtoCopyWith<$Res> {
  _$ImageResponseDtoCopyWithImpl(this._self, this._then);

  final ImageResponseDto _self;
  final $Res Function(ImageResponseDto) _then;

/// Create a copy of ImageResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? imageUrl = freezed,Object? publicId = freezed,}) {
  return _then(ImageResponseDto(
imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,publicId: freezed == publicId ? _self.publicId : publicId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ImageResponseDto].
extension ImageResponseDtoPatterns on ImageResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImageResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImageResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImageResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _ImageResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImageResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ImageResponseDto() when $default != null:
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
case _ImageResponseDto() when $default != null:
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
case _ImageResponseDto():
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
case _ImageResponseDto() when $default != null:
return $default(_that.imageUrl,_that.publicId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImageResponseDto implements ImageResponseDto {
  const _ImageResponseDto({this.imageUrl, this.publicId});
  factory _ImageResponseDto.fromJson(Map<String, dynamic> json) => _$ImageResponseDtoFromJson(json);

@override final  String? imageUrl;
@override final  String? publicId;

/// Create a copy of ImageResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImageResponseDtoCopyWith<_ImageResponseDto> get copyWith => __$ImageResponseDtoCopyWithImpl<_ImageResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImageResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImageResponseDto&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.publicId, publicId) || other.publicId == publicId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,imageUrl,publicId);
}

@override
String toString() {
    return 'ImageResponseDto(imageUrl: $imageUrl, publicId: $publicId)';
}


}

/// @nodoc
abstract mixin class _$ImageResponseDtoCopyWith<$Res> implements $ImageResponseDtoCopyWith<$Res> {
  factory _$ImageResponseDtoCopyWith(_ImageResponseDto value, $Res Function(_ImageResponseDto) _then) = __$ImageResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String? imageUrl, String? publicId
});




}
/// @nodoc
class __$ImageResponseDtoCopyWithImpl<$Res>
    implements _$ImageResponseDtoCopyWith<$Res> {
  __$ImageResponseDtoCopyWithImpl(this._self, this._then);

  final _ImageResponseDto _self;
  final $Res Function(_ImageResponseDto) _then;

/// Create a copy of ImageResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? imageUrl = freezed,Object? publicId = freezed,}) {
  return _then(_ImageResponseDto(
imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,publicId: freezed == publicId ? _self.publicId : publicId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$UserResponseDto {

 List<String>? get focusArea; String get status;@JsonKey(name: '_id') String get id; String? get phoneNumber; String get email; bool get isRegistrationComplete; bool get isVerified; DateTime? get createdAt; DateTime? get updatedAt; String? get firstName; String? get lastName; List<String>? get specialty; int? get yearsOfExperience; String get userType; ImageResponseDto? get image; String? get fitnessLevel; String? get gender; Map<String, dynamic>? get height; Map<String, dynamic>? get weight; String? get location; int? get age; CoachVerification? get coachVerification;
/// Create a copy of UserResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserResponseDtoCopyWith<UserResponseDto> get copyWith => _$UserResponseDtoCopyWithImpl<UserResponseDto>(this as UserResponseDto, _$identity);

  /// Serializes this UserResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserResponseDto&&const DeepCollectionEquality().equals(other.focusArea, _this.focusArea)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.phoneNumber, _this.phoneNumber) || other.phoneNumber == _this.phoneNumber)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.isRegistrationComplete, _this.isRegistrationComplete) || other.isRegistrationComplete == _this.isRegistrationComplete)&&(identical(other.isVerified, _this.isVerified) || other.isVerified == _this.isVerified)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&const DeepCollectionEquality().equals(other.specialty, _this.specialty)&&(identical(other.yearsOfExperience, _this.yearsOfExperience) || other.yearsOfExperience == _this.yearsOfExperience)&&(identical(other.userType, _this.userType) || other.userType == _this.userType)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.fitnessLevel, _this.fitnessLevel) || other.fitnessLevel == _this.fitnessLevel)&&(identical(other.gender, _this.gender) || other.gender == _this.gender)&&const DeepCollectionEquality().equals(other.height, _this.height)&&const DeepCollectionEquality().equals(other.weight, _this.weight)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.age, _this.age) || other.age == _this.age)&&(identical(other.coachVerification, _this.coachVerification) || other.coachVerification == _this.coachVerification));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserResponseDto;
  return Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_this.focusArea),_this.status,_this.id,_this.phoneNumber,_this.email,_this.isRegistrationComplete,_this.isVerified,_this.createdAt,_this.updatedAt,_this.firstName,_this.lastName,const DeepCollectionEquality().hash(_this.specialty),_this.yearsOfExperience,_this.userType,_this.image,_this.fitnessLevel,_this.gender,const DeepCollectionEquality().hash(_this.height),const DeepCollectionEquality().hash(_this.weight),_this.location,_this.age,_this.coachVerification]);
}

@override
String toString() {
  final _this = this as UserResponseDto;
  return 'UserResponseDto(focusArea: ${_this.focusArea}, status: ${_this.status}, id: ${_this.id}, phoneNumber: ${_this.phoneNumber}, email: ${_this.email}, isRegistrationComplete: ${_this.isRegistrationComplete}, isVerified: ${_this.isVerified}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, specialty: ${_this.specialty}, yearsOfExperience: ${_this.yearsOfExperience}, userType: ${_this.userType}, image: ${_this.image}, fitnessLevel: ${_this.fitnessLevel}, gender: ${_this.gender}, height: ${_this.height}, weight: ${_this.weight}, location: ${_this.location}, age: ${_this.age}, coachVerification: ${_this.coachVerification})';
}


}

/// @nodoc
abstract mixin class $UserResponseDtoCopyWith<$Res>  {
  factory $UserResponseDtoCopyWith(UserResponseDto value, $Res Function(UserResponseDto) _then) = _$UserResponseDtoCopyWithImpl;
@useResult
$Res call({
 List<String>? focusArea, String status,@JsonKey(name: '_id') String id, String? phoneNumber, String email, bool isRegistrationComplete, bool isVerified, DateTime? createdAt, DateTime? updatedAt, String? firstName, String? lastName, List<String>? specialty, int? yearsOfExperience, String userType, ImageResponseDto? image, String? fitnessLevel, String? gender, Map<String, dynamic>? height, Map<String, dynamic>? weight, String? location, int? age, CoachVerification? coachVerification
});


$ImageResponseDtoCopyWith<$Res>? get image;$CoachVerificationCopyWith<$Res>? get coachVerification;

}
/// @nodoc
class _$UserResponseDtoCopyWithImpl<$Res>
    implements $UserResponseDtoCopyWith<$Res> {
  _$UserResponseDtoCopyWithImpl(this._self, this._then);

  final UserResponseDto _self;
  final $Res Function(UserResponseDto) _then;

/// Create a copy of UserResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? focusArea = freezed,Object? status = null,Object? id = null,Object? phoneNumber = freezed,Object? email = null,Object? isRegistrationComplete = null,Object? isVerified = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? firstName = freezed,Object? lastName = freezed,Object? specialty = freezed,Object? yearsOfExperience = freezed,Object? userType = null,Object? image = freezed,Object? fitnessLevel = freezed,Object? gender = freezed,Object? height = freezed,Object? weight = freezed,Object? location = freezed,Object? age = freezed,Object? coachVerification = freezed,}) {
  return _then(UserResponseDto(
focusArea: freezed == focusArea ? _self.focusArea : focusArea // ignore: cast_nullable_to_non_nullable
as List<String>?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: freezed == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String?,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,isRegistrationComplete: null == isRegistrationComplete ? _self.isRegistrationComplete : isRegistrationComplete // ignore: cast_nullable_to_non_nullable
as bool,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,specialty: freezed == specialty ? _self.specialty : specialty // ignore: cast_nullable_to_non_nullable
as List<String>?,yearsOfExperience: freezed == yearsOfExperience ? _self.yearsOfExperience : yearsOfExperience // ignore: cast_nullable_to_non_nullable
as int?,userType: null == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ImageResponseDto?,fitnessLevel: freezed == fitnessLevel ? _self.fitnessLevel : fitnessLevel // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int?,coachVerification: freezed == coachVerification ? _self.coachVerification : coachVerification // ignore: cast_nullable_to_non_nullable
as CoachVerification?,
  ));
}
/// Create a copy of UserResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageResponseDtoCopyWith<$Res>? get image {
    if (_self.image == null) {
    return null;
  }

  return $ImageResponseDtoCopyWith<$Res>(_self.image!, (value) {
    return _then(_self.copyWith(image: value));
  });
}/// Create a copy of UserResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoachVerificationCopyWith<$Res>? get coachVerification {
    if (_self.coachVerification == null) {
    return null;
  }

  return $CoachVerificationCopyWith<$Res>(_self.coachVerification!, (value) {
    return _then(_self.copyWith(coachVerification: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserResponseDto].
extension UserResponseDtoPatterns on UserResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _UserResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _UserResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String>? focusArea,  String status, @JsonKey(name: '_id')  String id,  String? phoneNumber,  String email,  bool isRegistrationComplete,  bool isVerified,  DateTime? createdAt,  DateTime? updatedAt,  String? firstName,  String? lastName,  List<String>? specialty,  int? yearsOfExperience,  String userType,  ImageResponseDto? image,  String? fitnessLevel,  String? gender,  Map<String, dynamic>? height,  Map<String, dynamic>? weight,  String? location,  int? age,  CoachVerification? coachVerification)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserResponseDto() when $default != null:
return $default(_that.focusArea,_that.status,_that.id,_that.phoneNumber,_that.email,_that.isRegistrationComplete,_that.isVerified,_that.createdAt,_that.updatedAt,_that.firstName,_that.lastName,_that.specialty,_that.yearsOfExperience,_that.userType,_that.image,_that.fitnessLevel,_that.gender,_that.height,_that.weight,_that.location,_that.age,_that.coachVerification);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String>? focusArea,  String status, @JsonKey(name: '_id')  String id,  String? phoneNumber,  String email,  bool isRegistrationComplete,  bool isVerified,  DateTime? createdAt,  DateTime? updatedAt,  String? firstName,  String? lastName,  List<String>? specialty,  int? yearsOfExperience,  String userType,  ImageResponseDto? image,  String? fitnessLevel,  String? gender,  Map<String, dynamic>? height,  Map<String, dynamic>? weight,  String? location,  int? age,  CoachVerification? coachVerification)  $default,) {final _that = this;
switch (_that) {
case _UserResponseDto():
return $default(_that.focusArea,_that.status,_that.id,_that.phoneNumber,_that.email,_that.isRegistrationComplete,_that.isVerified,_that.createdAt,_that.updatedAt,_that.firstName,_that.lastName,_that.specialty,_that.yearsOfExperience,_that.userType,_that.image,_that.fitnessLevel,_that.gender,_that.height,_that.weight,_that.location,_that.age,_that.coachVerification);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String>? focusArea,  String status, @JsonKey(name: '_id')  String id,  String? phoneNumber,  String email,  bool isRegistrationComplete,  bool isVerified,  DateTime? createdAt,  DateTime? updatedAt,  String? firstName,  String? lastName,  List<String>? specialty,  int? yearsOfExperience,  String userType,  ImageResponseDto? image,  String? fitnessLevel,  String? gender,  Map<String, dynamic>? height,  Map<String, dynamic>? weight,  String? location,  int? age,  CoachVerification? coachVerification)?  $default,) {final _that = this;
switch (_that) {
case _UserResponseDto() when $default != null:
return $default(_that.focusArea,_that.status,_that.id,_that.phoneNumber,_that.email,_that.isRegistrationComplete,_that.isVerified,_that.createdAt,_that.updatedAt,_that.firstName,_that.lastName,_that.specialty,_that.yearsOfExperience,_that.userType,_that.image,_that.fitnessLevel,_that.gender,_that.height,_that.weight,_that.location,_that.age,_that.coachVerification);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserResponseDto extends UserResponseDto {
  const _UserResponseDto({ List<String>? focusArea, required this.status, @JsonKey(name: '_id') required this.id, this.phoneNumber, required this.email, required this.isRegistrationComplete, required this.isVerified, this.createdAt, this.updatedAt, this.firstName, this.lastName,  List<String>? specialty, this.yearsOfExperience, required this.userType, this.image, this.fitnessLevel, this.gender,  Map<String, dynamic>? height,  Map<String, dynamic>? weight, this.location, this.age, this.coachVerification}): _focusArea = focusArea,_specialty = specialty,_height = height,_weight = weight,super._();
  factory _UserResponseDto.fromJson(Map<String, dynamic> json) => _$UserResponseDtoFromJson(json);

 final  List<String>? _focusArea;
@override List<String>? get focusArea {
  final value = _focusArea;
  if (value == null) return null;
  if (_focusArea is EqualUnmodifiableListView) return _focusArea;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String status;
@override@JsonKey(name: '_id') final  String id;
@override final  String? phoneNumber;
@override final  String email;
@override final  bool isRegistrationComplete;
@override final  bool isVerified;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;
@override final  String? firstName;
@override final  String? lastName;
 final  List<String>? _specialty;
@override List<String>? get specialty {
  final value = _specialty;
  if (value == null) return null;
  if (_specialty is EqualUnmodifiableListView) return _specialty;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  int? yearsOfExperience;
@override final  String userType;
@override final  ImageResponseDto? image;
@override final  String? fitnessLevel;
@override final  String? gender;
 final  Map<String, dynamic>? _height;
@override Map<String, dynamic>? get height {
  final value = _height;
  if (value == null) return null;
  if (_height is EqualUnmodifiableMapView) return _height;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _weight;
@override Map<String, dynamic>? get weight {
  final value = _weight;
  if (value == null) return null;
  if (_weight is EqualUnmodifiableMapView) return _weight;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  String? location;
@override final  int? age;
@override final  CoachVerification? coachVerification;

/// Create a copy of UserResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserResponseDtoCopyWith<_UserResponseDto> get copyWith => __$UserResponseDtoCopyWithImpl<_UserResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserResponseDto&&const DeepCollectionEquality().equals(other.focusArea, _focusArea)&&(identical(other.status, status) || other.status == status)&&(identical(other.id, id) || other.id == id)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.email, email) || other.email == email)&&(identical(other.isRegistrationComplete, isRegistrationComplete) || other.isRegistrationComplete == isRegistrationComplete)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&const DeepCollectionEquality().equals(other.specialty, _specialty)&&(identical(other.yearsOfExperience, yearsOfExperience) || other.yearsOfExperience == yearsOfExperience)&&(identical(other.userType, userType) || other.userType == userType)&&(identical(other.image, image) || other.image == image)&&(identical(other.fitnessLevel, fitnessLevel) || other.fitnessLevel == fitnessLevel)&&(identical(other.gender, gender) || other.gender == gender)&&const DeepCollectionEquality().equals(other.height, _height)&&const DeepCollectionEquality().equals(other.weight, _weight)&&(identical(other.location, location) || other.location == location)&&(identical(other.age, age) || other.age == age)&&(identical(other.coachVerification, coachVerification) || other.coachVerification == coachVerification));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_focusArea),status,id,phoneNumber,email,isRegistrationComplete,isVerified,createdAt,updatedAt,firstName,lastName,const DeepCollectionEquality().hash(_specialty),yearsOfExperience,userType,image,fitnessLevel,gender,const DeepCollectionEquality().hash(_height),const DeepCollectionEquality().hash(_weight),location,age,coachVerification]);
}

@override
String toString() {
    return 'UserResponseDto(focusArea: $focusArea, status: $status, id: $id, phoneNumber: $phoneNumber, email: $email, isRegistrationComplete: $isRegistrationComplete, isVerified: $isVerified, createdAt: $createdAt, updatedAt: $updatedAt, firstName: $firstName, lastName: $lastName, specialty: $specialty, yearsOfExperience: $yearsOfExperience, userType: $userType, image: $image, fitnessLevel: $fitnessLevel, gender: $gender, height: $height, weight: $weight, location: $location, age: $age, coachVerification: $coachVerification)';
}


}

/// @nodoc
abstract mixin class _$UserResponseDtoCopyWith<$Res> implements $UserResponseDtoCopyWith<$Res> {
  factory _$UserResponseDtoCopyWith(_UserResponseDto value, $Res Function(_UserResponseDto) _then) = __$UserResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 List<String>? focusArea, String status,@JsonKey(name: '_id') String id, String? phoneNumber, String email, bool isRegistrationComplete, bool isVerified, DateTime? createdAt, DateTime? updatedAt, String? firstName, String? lastName, List<String>? specialty, int? yearsOfExperience, String userType, ImageResponseDto? image, String? fitnessLevel, String? gender, Map<String, dynamic>? height, Map<String, dynamic>? weight, String? location, int? age, CoachVerification? coachVerification
});


@override $ImageResponseDtoCopyWith<$Res>? get image;@override $CoachVerificationCopyWith<$Res>? get coachVerification;

}
/// @nodoc
class __$UserResponseDtoCopyWithImpl<$Res>
    implements _$UserResponseDtoCopyWith<$Res> {
  __$UserResponseDtoCopyWithImpl(this._self, this._then);

  final _UserResponseDto _self;
  final $Res Function(_UserResponseDto) _then;

/// Create a copy of UserResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? focusArea = freezed,Object? status = null,Object? id = null,Object? phoneNumber = freezed,Object? email = null,Object? isRegistrationComplete = null,Object? isVerified = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? firstName = freezed,Object? lastName = freezed,Object? specialty = freezed,Object? yearsOfExperience = freezed,Object? userType = null,Object? image = freezed,Object? fitnessLevel = freezed,Object? gender = freezed,Object? height = freezed,Object? weight = freezed,Object? location = freezed,Object? age = freezed,Object? coachVerification = freezed,}) {
  return _then(_UserResponseDto(
focusArea: freezed == focusArea ? _self._focusArea : focusArea // ignore: cast_nullable_to_non_nullable
as List<String>?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: freezed == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String?,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,isRegistrationComplete: null == isRegistrationComplete ? _self.isRegistrationComplete : isRegistrationComplete // ignore: cast_nullable_to_non_nullable
as bool,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,specialty: freezed == specialty ? _self._specialty : specialty // ignore: cast_nullable_to_non_nullable
as List<String>?,yearsOfExperience: freezed == yearsOfExperience ? _self.yearsOfExperience : yearsOfExperience // ignore: cast_nullable_to_non_nullable
as int?,userType: null == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ImageResponseDto?,fitnessLevel: freezed == fitnessLevel ? _self.fitnessLevel : fitnessLevel // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,height: freezed == height ? _self._height : height // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,weight: freezed == weight ? _self._weight : weight // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int?,coachVerification: freezed == coachVerification ? _self.coachVerification : coachVerification // ignore: cast_nullable_to_non_nullable
as CoachVerification?,
  ));
}

/// Create a copy of UserResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageResponseDtoCopyWith<$Res>? get image {
    if (_self.image == null) {
    return null;
  }

  return $ImageResponseDtoCopyWith<$Res>(_self.image!, (value) {
    return _then(_self.copyWith(image: value));
  });
}/// Create a copy of UserResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoachVerificationCopyWith<$Res>? get coachVerification {
    if (_self.coachVerification == null) {
    return null;
  }

  return $CoachVerificationCopyWith<$Res>(_self.coachVerification!, (value) {
    return _then(_self.copyWith(coachVerification: value));
  });
}
}

// dart format on
