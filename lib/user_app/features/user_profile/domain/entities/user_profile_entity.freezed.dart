// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_profile_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
ProfileEntity _$ProfileEntityFromJson(
  Map<String, dynamic> json
) {
        switch (json['runtimeType']) {
                  case 'userProfile':
          return UserProfileEntity.fromJson(
            json
          );
                case 'coachProfile':
          return CoachProfileEntity.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'runtimeType',
  'ProfileEntity',
  'Invalid union type "${json['runtimeType']}"!'
);
        }
      
}

/// @nodoc
mixin _$ProfileEntity {

 String get gender;
/// Create a copy of ProfileEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileEntityCopyWith<ProfileEntity> get copyWith => _$ProfileEntityCopyWithImpl<ProfileEntity>(this as ProfileEntity, _$identity);

  /// Serializes this ProfileEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProfileEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileEntity&&(identical(other.gender, _this.gender) || other.gender == _this.gender));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProfileEntity;
  return Object.hash(runtimeType,_this.gender);
}

@override
String toString() {
  final _this = this as ProfileEntity;
  return 'ProfileEntity(gender: ${_this.gender})';
}


}

/// @nodoc
abstract mixin class $ProfileEntityCopyWith<$Res>  {
  factory $ProfileEntityCopyWith(ProfileEntity value, $Res Function(ProfileEntity) _then) = _$ProfileEntityCopyWithImpl;
@useResult
$Res call({
 String gender
});




}
/// @nodoc
class _$ProfileEntityCopyWithImpl<$Res>
    implements $ProfileEntityCopyWith<$Res> {
  _$ProfileEntityCopyWithImpl(this._self, this._then);

  final ProfileEntity _self;
  final $Res Function(ProfileEntity) _then;

/// Create a copy of ProfileEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gender = null,}) {
  return _then(_self.copyWith(
gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileEntity].
extension ProfileEntityPatterns on ProfileEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( UserProfileEntity value)?  userProfile,TResult Function( CoachProfileEntity value)?  coachProfile,required TResult orElse(),}){
final _that = this;
switch (_that) {
case UserProfileEntity() when userProfile != null:
return userProfile(_that);case CoachProfileEntity() when coachProfile != null:
return coachProfile(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( UserProfileEntity value)  userProfile,required TResult Function( CoachProfileEntity value)  coachProfile,}){
final _that = this;
switch (_that) {
case UserProfileEntity():
return userProfile(_that);case CoachProfileEntity():
return coachProfile(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( UserProfileEntity value)?  userProfile,TResult? Function( CoachProfileEntity value)?  coachProfile,}){
final _that = this;
switch (_that) {
case UserProfileEntity() when userProfile != null:
return userProfile(_that);case CoachProfileEntity() when coachProfile != null:
return coachProfile(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String gender,  String? age,  Map<String, dynamic>? weight,  Map<String, dynamic>? height,  List<String> fitnessGoal,  FitnessLevel fitnessLevel)?  userProfile,TResult Function( String gender,  String yearsOfExperience,  String location,  List<String> specialty,  CoachVerification? coachVerification)?  coachProfile,required TResult orElse(),}) {final _that = this;
switch (_that) {
case UserProfileEntity() when userProfile != null:
return userProfile(_that.gender,_that.age,_that.weight,_that.height,_that.fitnessGoal,_that.fitnessLevel);case CoachProfileEntity() when coachProfile != null:
return coachProfile(_that.gender,_that.yearsOfExperience,_that.location,_that.specialty,_that.coachVerification);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String gender,  String? age,  Map<String, dynamic>? weight,  Map<String, dynamic>? height,  List<String> fitnessGoal,  FitnessLevel fitnessLevel)  userProfile,required TResult Function( String gender,  String yearsOfExperience,  String location,  List<String> specialty,  CoachVerification? coachVerification)  coachProfile,}) {final _that = this;
switch (_that) {
case UserProfileEntity():
return userProfile(_that.gender,_that.age,_that.weight,_that.height,_that.fitnessGoal,_that.fitnessLevel);case CoachProfileEntity():
return coachProfile(_that.gender,_that.yearsOfExperience,_that.location,_that.specialty,_that.coachVerification);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String gender,  String? age,  Map<String, dynamic>? weight,  Map<String, dynamic>? height,  List<String> fitnessGoal,  FitnessLevel fitnessLevel)?  userProfile,TResult? Function( String gender,  String yearsOfExperience,  String location,  List<String> specialty,  CoachVerification? coachVerification)?  coachProfile,}) {final _that = this;
switch (_that) {
case UserProfileEntity() when userProfile != null:
return userProfile(_that.gender,_that.age,_that.weight,_that.height,_that.fitnessGoal,_that.fitnessLevel);case CoachProfileEntity() when coachProfile != null:
return coachProfile(_that.gender,_that.yearsOfExperience,_that.location,_that.specialty,_that.coachVerification);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class UserProfileEntity extends ProfileEntity {
  const UserProfileEntity({required this.gender, this.age,  Map<String, dynamic>? weight,  Map<String, dynamic>? height, required  List<String> fitnessGoal, required this.fitnessLevel,  String? $type}): _weight = weight,_height = height,_fitnessGoal = fitnessGoal,$type = $type ?? 'userProfile',super._();
  factory UserProfileEntity.fromJson(Map<String, dynamic> json) => _$UserProfileEntityFromJson(json);

@override final  String gender;
 final  String? age;
 final  Map<String, dynamic>? _weight;
 Map<String, dynamic>? get weight {
  final value = _weight;
  if (value == null) return null;
  if (_weight is EqualUnmodifiableMapView) return _weight;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _height;
 Map<String, dynamic>? get height {
  final value = _height;
  if (value == null) return null;
  if (_height is EqualUnmodifiableMapView) return _height;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  List<String> _fitnessGoal;
 List<String> get fitnessGoal {
  if (_fitnessGoal is EqualUnmodifiableListView) return _fitnessGoal;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fitnessGoal);
}

 final  FitnessLevel fitnessLevel;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of ProfileEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserProfileEntityCopyWith<UserProfileEntity> get copyWith => _$UserProfileEntityCopyWithImpl<UserProfileEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserProfileEntityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UserProfileEntity&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.age, age) || other.age == age)&&const DeepCollectionEquality().equals(other.weight, _weight)&&const DeepCollectionEquality().equals(other.height, _height)&&const DeepCollectionEquality().equals(other.fitnessGoal, _fitnessGoal)&&(identical(other.fitnessLevel, fitnessLevel) || other.fitnessLevel == fitnessLevel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,gender,age,const DeepCollectionEquality().hash(_weight),const DeepCollectionEquality().hash(_height),const DeepCollectionEquality().hash(_fitnessGoal),fitnessLevel);
}

@override
String toString() {
    return 'ProfileEntity.userProfile(gender: $gender, age: $age, weight: $weight, height: $height, fitnessGoal: $fitnessGoal, fitnessLevel: $fitnessLevel)';
}


}

/// @nodoc
abstract mixin class $UserProfileEntityCopyWith<$Res> implements $ProfileEntityCopyWith<$Res> {
  factory $UserProfileEntityCopyWith(UserProfileEntity value, $Res Function(UserProfileEntity) _then) = _$UserProfileEntityCopyWithImpl;
@override @useResult
$Res call({
 String gender, String? age, Map<String, dynamic>? weight, Map<String, dynamic>? height, List<String> fitnessGoal, FitnessLevel fitnessLevel
});




}
/// @nodoc
class _$UserProfileEntityCopyWithImpl<$Res>
    implements $UserProfileEntityCopyWith<$Res> {
  _$UserProfileEntityCopyWithImpl(this._self, this._then);

  final UserProfileEntity _self;
  final $Res Function(UserProfileEntity) _then;

/// Create a copy of ProfileEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gender = null,Object? age = freezed,Object? weight = freezed,Object? height = freezed,Object? fitnessGoal = null,Object? fitnessLevel = null,}) {
  return _then(UserProfileEntity(
gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as String?,weight: freezed == weight ? _self._weight : weight // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,height: freezed == height ? _self._height : height // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,fitnessGoal: null == fitnessGoal ? _self._fitnessGoal : fitnessGoal // ignore: cast_nullable_to_non_nullable
as List<String>,fitnessLevel: null == fitnessLevel ? _self.fitnessLevel : fitnessLevel // ignore: cast_nullable_to_non_nullable
as FitnessLevel,
  ));
}


}

/// @nodoc
@JsonSerializable()

class CoachProfileEntity extends ProfileEntity {
  const CoachProfileEntity({required this.gender, required this.yearsOfExperience, required this.location, required  List<String> specialty, this.coachVerification,  String? $type}): _specialty = specialty,$type = $type ?? 'coachProfile',super._();
  factory CoachProfileEntity.fromJson(Map<String, dynamic> json) => _$CoachProfileEntityFromJson(json);

@override final  String gender;
 final  String yearsOfExperience;
 final  String location;
 final  List<String> _specialty;
 List<String> get specialty {
  if (_specialty is EqualUnmodifiableListView) return _specialty;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_specialty);
}

 final  CoachVerification? coachVerification;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of ProfileEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoachProfileEntityCopyWith<CoachProfileEntity> get copyWith => _$CoachProfileEntityCopyWithImpl<CoachProfileEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CoachProfileEntityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CoachProfileEntity&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.yearsOfExperience, yearsOfExperience) || other.yearsOfExperience == yearsOfExperience)&&(identical(other.location, location) || other.location == location)&&const DeepCollectionEquality().equals(other.specialty, _specialty)&&(identical(other.coachVerification, coachVerification) || other.coachVerification == coachVerification));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,gender,yearsOfExperience,location,const DeepCollectionEquality().hash(_specialty),coachVerification);
}

@override
String toString() {
    return 'ProfileEntity.coachProfile(gender: $gender, yearsOfExperience: $yearsOfExperience, location: $location, specialty: $specialty, coachVerification: $coachVerification)';
}


}

/// @nodoc
abstract mixin class $CoachProfileEntityCopyWith<$Res> implements $ProfileEntityCopyWith<$Res> {
  factory $CoachProfileEntityCopyWith(CoachProfileEntity value, $Res Function(CoachProfileEntity) _then) = _$CoachProfileEntityCopyWithImpl;
@override @useResult
$Res call({
 String gender, String yearsOfExperience, String location, List<String> specialty, CoachVerification? coachVerification
});


$CoachVerificationCopyWith<$Res>? get coachVerification;

}
/// @nodoc
class _$CoachProfileEntityCopyWithImpl<$Res>
    implements $CoachProfileEntityCopyWith<$Res> {
  _$CoachProfileEntityCopyWithImpl(this._self, this._then);

  final CoachProfileEntity _self;
  final $Res Function(CoachProfileEntity) _then;

/// Create a copy of ProfileEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gender = null,Object? yearsOfExperience = null,Object? location = null,Object? specialty = null,Object? coachVerification = freezed,}) {
  return _then(CoachProfileEntity(
gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,yearsOfExperience: null == yearsOfExperience ? _self.yearsOfExperience : yearsOfExperience // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,specialty: null == specialty ? _self._specialty : specialty // ignore: cast_nullable_to_non_nullable
as List<String>,coachVerification: freezed == coachVerification ? _self.coachVerification : coachVerification // ignore: cast_nullable_to_non_nullable
as CoachVerification?,
  ));
}

/// Create a copy of ProfileEntity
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


/// @nodoc
mixin _$CoachVerification {

 CoachVerificationStatus get status; String? get reviewedAt; String? get submittedAt; VerificationDocument? get coachCertificate; VerificationDocument? get governmentIssuedId;
/// Create a copy of CoachVerification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoachVerificationCopyWith<CoachVerification> get copyWith => _$CoachVerificationCopyWithImpl<CoachVerification>(this as CoachVerification, _$identity);

  /// Serializes this CoachVerification to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CoachVerification;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoachVerification&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.reviewedAt, _this.reviewedAt) || other.reviewedAt == _this.reviewedAt)&&(identical(other.submittedAt, _this.submittedAt) || other.submittedAt == _this.submittedAt)&&(identical(other.coachCertificate, _this.coachCertificate) || other.coachCertificate == _this.coachCertificate)&&(identical(other.governmentIssuedId, _this.governmentIssuedId) || other.governmentIssuedId == _this.governmentIssuedId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CoachVerification;
  return Object.hash(runtimeType,_this.status,_this.reviewedAt,_this.submittedAt,_this.coachCertificate,_this.governmentIssuedId);
}

@override
String toString() {
  final _this = this as CoachVerification;
  return 'CoachVerification(status: ${_this.status}, reviewedAt: ${_this.reviewedAt}, submittedAt: ${_this.submittedAt}, coachCertificate: ${_this.coachCertificate}, governmentIssuedId: ${_this.governmentIssuedId})';
}


}

/// @nodoc
abstract mixin class $CoachVerificationCopyWith<$Res>  {
  factory $CoachVerificationCopyWith(CoachVerification value, $Res Function(CoachVerification) _then) = _$CoachVerificationCopyWithImpl;
@useResult
$Res call({
 CoachVerificationStatus status, String? reviewedAt, String? submittedAt, VerificationDocument? coachCertificate, VerificationDocument? governmentIssuedId
});


$VerificationDocumentCopyWith<$Res>? get coachCertificate;$VerificationDocumentCopyWith<$Res>? get governmentIssuedId;

}
/// @nodoc
class _$CoachVerificationCopyWithImpl<$Res>
    implements $CoachVerificationCopyWith<$Res> {
  _$CoachVerificationCopyWithImpl(this._self, this._then);

  final CoachVerification _self;
  final $Res Function(CoachVerification) _then;

/// Create a copy of CoachVerification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? reviewedAt = freezed,Object? submittedAt = freezed,Object? coachCertificate = freezed,Object? governmentIssuedId = freezed,}) {
  return _then(CoachVerification(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CoachVerificationStatus,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as String?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,coachCertificate: freezed == coachCertificate ? _self.coachCertificate : coachCertificate // ignore: cast_nullable_to_non_nullable
as VerificationDocument?,governmentIssuedId: freezed == governmentIssuedId ? _self.governmentIssuedId : governmentIssuedId // ignore: cast_nullable_to_non_nullable
as VerificationDocument?,
  ));
}
/// Create a copy of CoachVerification
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VerificationDocumentCopyWith<$Res>? get coachCertificate {
    if (_self.coachCertificate == null) {
    return null;
  }

  return $VerificationDocumentCopyWith<$Res>(_self.coachCertificate!, (value) {
    return _then(_self.copyWith(coachCertificate: value));
  });
}/// Create a copy of CoachVerification
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VerificationDocumentCopyWith<$Res>? get governmentIssuedId {
    if (_self.governmentIssuedId == null) {
    return null;
  }

  return $VerificationDocumentCopyWith<$Res>(_self.governmentIssuedId!, (value) {
    return _then(_self.copyWith(governmentIssuedId: value));
  });
}
}


/// Adds pattern-matching-related methods to [CoachVerification].
extension CoachVerificationPatterns on CoachVerification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoachVerification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoachVerification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoachVerification value)  $default,){
final _that = this;
switch (_that) {
case _CoachVerification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoachVerification value)?  $default,){
final _that = this;
switch (_that) {
case _CoachVerification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CoachVerificationStatus status,  String? reviewedAt,  String? submittedAt,  VerificationDocument? coachCertificate,  VerificationDocument? governmentIssuedId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoachVerification() when $default != null:
return $default(_that.status,_that.reviewedAt,_that.submittedAt,_that.coachCertificate,_that.governmentIssuedId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CoachVerificationStatus status,  String? reviewedAt,  String? submittedAt,  VerificationDocument? coachCertificate,  VerificationDocument? governmentIssuedId)  $default,) {final _that = this;
switch (_that) {
case _CoachVerification():
return $default(_that.status,_that.reviewedAt,_that.submittedAt,_that.coachCertificate,_that.governmentIssuedId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CoachVerificationStatus status,  String? reviewedAt,  String? submittedAt,  VerificationDocument? coachCertificate,  VerificationDocument? governmentIssuedId)?  $default,) {final _that = this;
switch (_that) {
case _CoachVerification() when $default != null:
return $default(_that.status,_that.reviewedAt,_that.submittedAt,_that.coachCertificate,_that.governmentIssuedId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CoachVerification implements CoachVerification {
  const _CoachVerification({required this.status, this.reviewedAt, this.submittedAt, this.coachCertificate, this.governmentIssuedId});
  factory _CoachVerification.fromJson(Map<String, dynamic> json) => _$CoachVerificationFromJson(json);

@override final  CoachVerificationStatus status;
@override final  String? reviewedAt;
@override final  String? submittedAt;
@override final  VerificationDocument? coachCertificate;
@override final  VerificationDocument? governmentIssuedId;

/// Create a copy of CoachVerification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoachVerificationCopyWith<_CoachVerification> get copyWith => __$CoachVerificationCopyWithImpl<_CoachVerification>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CoachVerificationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachVerification&&(identical(other.status, status) || other.status == status)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.coachCertificate, coachCertificate) || other.coachCertificate == coachCertificate)&&(identical(other.governmentIssuedId, governmentIssuedId) || other.governmentIssuedId == governmentIssuedId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,reviewedAt,submittedAt,coachCertificate,governmentIssuedId);
}

@override
String toString() {
    return 'CoachVerification(status: $status, reviewedAt: $reviewedAt, submittedAt: $submittedAt, coachCertificate: $coachCertificate, governmentIssuedId: $governmentIssuedId)';
}


}

/// @nodoc
abstract mixin class _$CoachVerificationCopyWith<$Res> implements $CoachVerificationCopyWith<$Res> {
  factory _$CoachVerificationCopyWith(_CoachVerification value, $Res Function(_CoachVerification) _then) = __$CoachVerificationCopyWithImpl;
@override @useResult
$Res call({
 CoachVerificationStatus status, String? reviewedAt, String? submittedAt, VerificationDocument? coachCertificate, VerificationDocument? governmentIssuedId
});


@override $VerificationDocumentCopyWith<$Res>? get coachCertificate;@override $VerificationDocumentCopyWith<$Res>? get governmentIssuedId;

}
/// @nodoc
class __$CoachVerificationCopyWithImpl<$Res>
    implements _$CoachVerificationCopyWith<$Res> {
  __$CoachVerificationCopyWithImpl(this._self, this._then);

  final _CoachVerification _self;
  final $Res Function(_CoachVerification) _then;

/// Create a copy of CoachVerification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? reviewedAt = freezed,Object? submittedAt = freezed,Object? coachCertificate = freezed,Object? governmentIssuedId = freezed,}) {
  return _then(_CoachVerification(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CoachVerificationStatus,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as String?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,coachCertificate: freezed == coachCertificate ? _self.coachCertificate : coachCertificate // ignore: cast_nullable_to_non_nullable
as VerificationDocument?,governmentIssuedId: freezed == governmentIssuedId ? _self.governmentIssuedId : governmentIssuedId // ignore: cast_nullable_to_non_nullable
as VerificationDocument?,
  ));
}

/// Create a copy of CoachVerification
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VerificationDocumentCopyWith<$Res>? get coachCertificate {
    if (_self.coachCertificate == null) {
    return null;
  }

  return $VerificationDocumentCopyWith<$Res>(_self.coachCertificate!, (value) {
    return _then(_self.copyWith(coachCertificate: value));
  });
}/// Create a copy of CoachVerification
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VerificationDocumentCopyWith<$Res>? get governmentIssuedId {
    if (_self.governmentIssuedId == null) {
    return null;
  }

  return $VerificationDocumentCopyWith<$Res>(_self.governmentIssuedId!, (value) {
    return _then(_self.copyWith(governmentIssuedId: value));
  });
}
}


/// @nodoc
mixin _$VerificationDocument {

 String? get imageUrl; String? get publicId;
/// Create a copy of VerificationDocument
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VerificationDocumentCopyWith<VerificationDocument> get copyWith => _$VerificationDocumentCopyWithImpl<VerificationDocument>(this as VerificationDocument, _$identity);

  /// Serializes this VerificationDocument to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VerificationDocument;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VerificationDocument&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.publicId, _this.publicId) || other.publicId == _this.publicId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VerificationDocument;
  return Object.hash(runtimeType,_this.imageUrl,_this.publicId);
}

@override
String toString() {
  final _this = this as VerificationDocument;
  return 'VerificationDocument(imageUrl: ${_this.imageUrl}, publicId: ${_this.publicId})';
}


}

/// @nodoc
abstract mixin class $VerificationDocumentCopyWith<$Res>  {
  factory $VerificationDocumentCopyWith(VerificationDocument value, $Res Function(VerificationDocument) _then) = _$VerificationDocumentCopyWithImpl;
@useResult
$Res call({
 String? imageUrl, String? publicId
});




}
/// @nodoc
class _$VerificationDocumentCopyWithImpl<$Res>
    implements $VerificationDocumentCopyWith<$Res> {
  _$VerificationDocumentCopyWithImpl(this._self, this._then);

  final VerificationDocument _self;
  final $Res Function(VerificationDocument) _then;

/// Create a copy of VerificationDocument
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? imageUrl = freezed,Object? publicId = freezed,}) {
  return _then(VerificationDocument(
imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,publicId: freezed == publicId ? _self.publicId : publicId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VerificationDocument].
extension VerificationDocumentPatterns on VerificationDocument {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VerificationDocument value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VerificationDocument() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VerificationDocument value)  $default,){
final _that = this;
switch (_that) {
case _VerificationDocument():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VerificationDocument value)?  $default,){
final _that = this;
switch (_that) {
case _VerificationDocument() when $default != null:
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
case _VerificationDocument() when $default != null:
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
case _VerificationDocument():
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
case _VerificationDocument() when $default != null:
return $default(_that.imageUrl,_that.publicId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VerificationDocument implements VerificationDocument {
  const _VerificationDocument({this.imageUrl, this.publicId});
  factory _VerificationDocument.fromJson(Map<String, dynamic> json) => _$VerificationDocumentFromJson(json);

@override final  String? imageUrl;
@override final  String? publicId;

/// Create a copy of VerificationDocument
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerificationDocumentCopyWith<_VerificationDocument> get copyWith => __$VerificationDocumentCopyWithImpl<_VerificationDocument>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VerificationDocumentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerificationDocument&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.publicId, publicId) || other.publicId == publicId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,imageUrl,publicId);
}

@override
String toString() {
    return 'VerificationDocument(imageUrl: $imageUrl, publicId: $publicId)';
}


}

/// @nodoc
abstract mixin class _$VerificationDocumentCopyWith<$Res> implements $VerificationDocumentCopyWith<$Res> {
  factory _$VerificationDocumentCopyWith(_VerificationDocument value, $Res Function(_VerificationDocument) _then) = __$VerificationDocumentCopyWithImpl;
@override @useResult
$Res call({
 String? imageUrl, String? publicId
});




}
/// @nodoc
class __$VerificationDocumentCopyWithImpl<$Res>
    implements _$VerificationDocumentCopyWith<$Res> {
  __$VerificationDocumentCopyWithImpl(this._self, this._then);

  final _VerificationDocument _self;
  final $Res Function(_VerificationDocument) _then;

/// Create a copy of VerificationDocument
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? imageUrl = freezed,Object? publicId = freezed,}) {
  return _then(_VerificationDocument(
imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,publicId: freezed == publicId ? _self.publicId : publicId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
