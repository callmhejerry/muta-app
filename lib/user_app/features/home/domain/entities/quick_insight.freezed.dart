// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quick_insight.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QuickInsight {

 String get key; String get title; String get value; String get message; String get status; int? get progress; String? get actionType; String? get actionLabel;
/// Create a copy of QuickInsight
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuickInsightCopyWith<QuickInsight> get copyWith => _$QuickInsightCopyWithImpl<QuickInsight>(this as QuickInsight, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as QuickInsight;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuickInsight&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.progress, _this.progress) || other.progress == _this.progress)&&(identical(other.actionType, _this.actionType) || other.actionType == _this.actionType)&&(identical(other.actionLabel, _this.actionLabel) || other.actionLabel == _this.actionLabel));
}


@override
int get hashCode {
  final _this = this as QuickInsight;
  return Object.hash(runtimeType,_this.key,_this.title,_this.value,_this.message,_this.status,_this.progress,_this.actionType,_this.actionLabel);
}

@override
String toString() {
  final _this = this as QuickInsight;
  return 'QuickInsight(key: ${_this.key}, title: ${_this.title}, value: ${_this.value}, message: ${_this.message}, status: ${_this.status}, progress: ${_this.progress}, actionType: ${_this.actionType}, actionLabel: ${_this.actionLabel})';
}


}

/// @nodoc
abstract mixin class $QuickInsightCopyWith<$Res>  {
  factory $QuickInsightCopyWith(QuickInsight value, $Res Function(QuickInsight) _then) = _$QuickInsightCopyWithImpl;
@useResult
$Res call({
 String key, String title, String value, String message, String status, int? progress, String? actionType, String? actionLabel
});




}
/// @nodoc
class _$QuickInsightCopyWithImpl<$Res>
    implements $QuickInsightCopyWith<$Res> {
  _$QuickInsightCopyWithImpl(this._self, this._then);

  final QuickInsight _self;
  final $Res Function(QuickInsight) _then;

/// Create a copy of QuickInsight
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? title = null,Object? value = null,Object? message = null,Object? status = null,Object? progress = freezed,Object? actionType = freezed,Object? actionLabel = freezed,}) {
  return _then(QuickInsight(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as int?,actionType: freezed == actionType ? _self.actionType : actionType // ignore: cast_nullable_to_non_nullable
as String?,actionLabel: freezed == actionLabel ? _self.actionLabel : actionLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [QuickInsight].
extension QuickInsightPatterns on QuickInsight {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuickInsight value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuickInsight() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuickInsight value)  $default,){
final _that = this;
switch (_that) {
case _QuickInsight():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuickInsight value)?  $default,){
final _that = this;
switch (_that) {
case _QuickInsight() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String title,  String value,  String message,  String status,  int? progress,  String? actionType,  String? actionLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuickInsight() when $default != null:
return $default(_that.key,_that.title,_that.value,_that.message,_that.status,_that.progress,_that.actionType,_that.actionLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String title,  String value,  String message,  String status,  int? progress,  String? actionType,  String? actionLabel)  $default,) {final _that = this;
switch (_that) {
case _QuickInsight():
return $default(_that.key,_that.title,_that.value,_that.message,_that.status,_that.progress,_that.actionType,_that.actionLabel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String title,  String value,  String message,  String status,  int? progress,  String? actionType,  String? actionLabel)?  $default,) {final _that = this;
switch (_that) {
case _QuickInsight() when $default != null:
return $default(_that.key,_that.title,_that.value,_that.message,_that.status,_that.progress,_that.actionType,_that.actionLabel);case _:
  return null;

}
}

}

/// @nodoc


class _QuickInsight implements QuickInsight {
  const _QuickInsight({required this.key, required this.title, required this.value, required this.message, required this.status, this.progress, this.actionType, this.actionLabel});
  

@override final  String key;
@override final  String title;
@override final  String value;
@override final  String message;
@override final  String status;
@override final  int? progress;
@override final  String? actionType;
@override final  String? actionLabel;

/// Create a copy of QuickInsight
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuickInsightCopyWith<_QuickInsight> get copyWith => __$QuickInsightCopyWithImpl<_QuickInsight>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuickInsight&&(identical(other.key, key) || other.key == key)&&(identical(other.title, title) || other.title == title)&&(identical(other.value, value) || other.value == value)&&(identical(other.message, message) || other.message == message)&&(identical(other.status, status) || other.status == status)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.actionType, actionType) || other.actionType == actionType)&&(identical(other.actionLabel, actionLabel) || other.actionLabel == actionLabel));
}


@override
int get hashCode {
    return Object.hash(runtimeType,key,title,value,message,status,progress,actionType,actionLabel);
}

@override
String toString() {
    return 'QuickInsight(key: $key, title: $title, value: $value, message: $message, status: $status, progress: $progress, actionType: $actionType, actionLabel: $actionLabel)';
}


}

/// @nodoc
abstract mixin class _$QuickInsightCopyWith<$Res> implements $QuickInsightCopyWith<$Res> {
  factory _$QuickInsightCopyWith(_QuickInsight value, $Res Function(_QuickInsight) _then) = __$QuickInsightCopyWithImpl;
@override @useResult
$Res call({
 String key, String title, String value, String message, String status, int? progress, String? actionType, String? actionLabel
});




}
/// @nodoc
class __$QuickInsightCopyWithImpl<$Res>
    implements _$QuickInsightCopyWith<$Res> {
  __$QuickInsightCopyWithImpl(this._self, this._then);

  final _QuickInsight _self;
  final $Res Function(_QuickInsight) _then;

/// Create a copy of QuickInsight
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? title = null,Object? value = null,Object? message = null,Object? status = null,Object? progress = freezed,Object? actionType = freezed,Object? actionLabel = freezed,}) {
  return _then(_QuickInsight(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as int?,actionType: freezed == actionType ? _self.actionType : actionType // ignore: cast_nullable_to_non_nullable
as String?,actionLabel: freezed == actionLabel ? _self.actionLabel : actionLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
