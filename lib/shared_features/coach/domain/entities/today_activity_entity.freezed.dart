// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'today_activity_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TodaysActivityEntity {

 int get newChats; int get unreadMessages; int get calls; int get chats;
/// Create a copy of TodaysActivityEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TodaysActivityEntityCopyWith<TodaysActivityEntity> get copyWith => _$TodaysActivityEntityCopyWithImpl<TodaysActivityEntity>(this as TodaysActivityEntity, _$identity);

  /// Serializes this TodaysActivityEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TodaysActivityEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TodaysActivityEntity&&(identical(other.newChats, _this.newChats) || other.newChats == _this.newChats)&&(identical(other.unreadMessages, _this.unreadMessages) || other.unreadMessages == _this.unreadMessages)&&(identical(other.calls, _this.calls) || other.calls == _this.calls)&&(identical(other.chats, _this.chats) || other.chats == _this.chats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TodaysActivityEntity;
  return Object.hash(runtimeType,_this.newChats,_this.unreadMessages,_this.calls,_this.chats);
}

@override
String toString() {
  final _this = this as TodaysActivityEntity;
  return 'TodaysActivityEntity(newChats: ${_this.newChats}, unreadMessages: ${_this.unreadMessages}, calls: ${_this.calls}, chats: ${_this.chats})';
}


}

/// @nodoc
abstract mixin class $TodaysActivityEntityCopyWith<$Res>  {
  factory $TodaysActivityEntityCopyWith(TodaysActivityEntity value, $Res Function(TodaysActivityEntity) _then) = _$TodaysActivityEntityCopyWithImpl;
@useResult
$Res call({
 int newChats, int unreadMessages, int calls, int chats
});




}
/// @nodoc
class _$TodaysActivityEntityCopyWithImpl<$Res>
    implements $TodaysActivityEntityCopyWith<$Res> {
  _$TodaysActivityEntityCopyWithImpl(this._self, this._then);

  final TodaysActivityEntity _self;
  final $Res Function(TodaysActivityEntity) _then;

/// Create a copy of TodaysActivityEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? newChats = null,Object? unreadMessages = null,Object? calls = null,Object? chats = null,}) {
  return _then(TodaysActivityEntity(
newChats: null == newChats ? _self.newChats : newChats // ignore: cast_nullable_to_non_nullable
as int,unreadMessages: null == unreadMessages ? _self.unreadMessages : unreadMessages // ignore: cast_nullable_to_non_nullable
as int,calls: null == calls ? _self.calls : calls // ignore: cast_nullable_to_non_nullable
as int,chats: null == chats ? _self.chats : chats // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TodaysActivityEntity].
extension TodaysActivityEntityPatterns on TodaysActivityEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TodaysActivityEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TodaysActivityEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TodaysActivityEntity value)  $default,){
final _that = this;
switch (_that) {
case _TodaysActivityEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TodaysActivityEntity value)?  $default,){
final _that = this;
switch (_that) {
case _TodaysActivityEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int newChats,  int unreadMessages,  int calls,  int chats)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TodaysActivityEntity() when $default != null:
return $default(_that.newChats,_that.unreadMessages,_that.calls,_that.chats);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int newChats,  int unreadMessages,  int calls,  int chats)  $default,) {final _that = this;
switch (_that) {
case _TodaysActivityEntity():
return $default(_that.newChats,_that.unreadMessages,_that.calls,_that.chats);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int newChats,  int unreadMessages,  int calls,  int chats)?  $default,) {final _that = this;
switch (_that) {
case _TodaysActivityEntity() when $default != null:
return $default(_that.newChats,_that.unreadMessages,_that.calls,_that.chats);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TodaysActivityEntity implements TodaysActivityEntity {
  const _TodaysActivityEntity({required this.newChats, required this.unreadMessages, required this.calls, required this.chats});
  factory _TodaysActivityEntity.fromJson(Map<String, dynamic> json) => _$TodaysActivityEntityFromJson(json);

@override final  int newChats;
@override final  int unreadMessages;
@override final  int calls;
@override final  int chats;

/// Create a copy of TodaysActivityEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TodaysActivityEntityCopyWith<_TodaysActivityEntity> get copyWith => __$TodaysActivityEntityCopyWithImpl<_TodaysActivityEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TodaysActivityEntityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TodaysActivityEntity&&(identical(other.newChats, newChats) || other.newChats == newChats)&&(identical(other.unreadMessages, unreadMessages) || other.unreadMessages == unreadMessages)&&(identical(other.calls, calls) || other.calls == calls)&&(identical(other.chats, chats) || other.chats == chats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,newChats,unreadMessages,calls,chats);
}

@override
String toString() {
    return 'TodaysActivityEntity(newChats: $newChats, unreadMessages: $unreadMessages, calls: $calls, chats: $chats)';
}


}

/// @nodoc
abstract mixin class _$TodaysActivityEntityCopyWith<$Res> implements $TodaysActivityEntityCopyWith<$Res> {
  factory _$TodaysActivityEntityCopyWith(_TodaysActivityEntity value, $Res Function(_TodaysActivityEntity) _then) = __$TodaysActivityEntityCopyWithImpl;
@override @useResult
$Res call({
 int newChats, int unreadMessages, int calls, int chats
});




}
/// @nodoc
class __$TodaysActivityEntityCopyWithImpl<$Res>
    implements _$TodaysActivityEntityCopyWith<$Res> {
  __$TodaysActivityEntityCopyWithImpl(this._self, this._then);

  final _TodaysActivityEntity _self;
  final $Res Function(_TodaysActivityEntity) _then;

/// Create a copy of TodaysActivityEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? newChats = null,Object? unreadMessages = null,Object? calls = null,Object? chats = null,}) {
  return _then(_TodaysActivityEntity(
newChats: null == newChats ? _self.newChats : newChats // ignore: cast_nullable_to_non_nullable
as int,unreadMessages: null == unreadMessages ? _self.unreadMessages : unreadMessages // ignore: cast_nullable_to_non_nullable
as int,calls: null == calls ? _self.calls : calls // ignore: cast_nullable_to_non_nullable
as int,chats: null == chats ? _self.chats : chats // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
