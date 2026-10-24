// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coach_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CoachStats {

 int get totalChats; int get totalAudioCalls; int get totalVideoCalls; int get totalSubs; StatsDay get statsDay; int get clients; int get chats; int get audioCalls; int get vidoeCalls;
/// Create a copy of CoachStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoachStatsCopyWith<CoachStats> get copyWith => _$CoachStatsCopyWithImpl<CoachStats>(this as CoachStats, _$identity);

  /// Serializes this CoachStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CoachStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoachStats&&(identical(other.totalChats, _this.totalChats) || other.totalChats == _this.totalChats)&&(identical(other.totalAudioCalls, _this.totalAudioCalls) || other.totalAudioCalls == _this.totalAudioCalls)&&(identical(other.totalVideoCalls, _this.totalVideoCalls) || other.totalVideoCalls == _this.totalVideoCalls)&&(identical(other.totalSubs, _this.totalSubs) || other.totalSubs == _this.totalSubs)&&(identical(other.statsDay, _this.statsDay) || other.statsDay == _this.statsDay)&&(identical(other.clients, _this.clients) || other.clients == _this.clients)&&(identical(other.chats, _this.chats) || other.chats == _this.chats)&&(identical(other.audioCalls, _this.audioCalls) || other.audioCalls == _this.audioCalls)&&(identical(other.vidoeCalls, _this.vidoeCalls) || other.vidoeCalls == _this.vidoeCalls));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CoachStats;
  return Object.hash(runtimeType,_this.totalChats,_this.totalAudioCalls,_this.totalVideoCalls,_this.totalSubs,_this.statsDay,_this.clients,_this.chats,_this.audioCalls,_this.vidoeCalls);
}

@override
String toString() {
  final _this = this as CoachStats;
  return 'CoachStats(totalChats: ${_this.totalChats}, totalAudioCalls: ${_this.totalAudioCalls}, totalVideoCalls: ${_this.totalVideoCalls}, totalSubs: ${_this.totalSubs}, statsDay: ${_this.statsDay}, clients: ${_this.clients}, chats: ${_this.chats}, audioCalls: ${_this.audioCalls}, vidoeCalls: ${_this.vidoeCalls})';
}


}

/// @nodoc
abstract mixin class $CoachStatsCopyWith<$Res>  {
  factory $CoachStatsCopyWith(CoachStats value, $Res Function(CoachStats) _then) = _$CoachStatsCopyWithImpl;
@useResult
$Res call({
 int totalChats, int totalAudioCalls, int totalVideoCalls, int totalSubs, StatsDay statsDay, int clients, int chats, int audioCalls, int vidoeCalls
});




}
/// @nodoc
class _$CoachStatsCopyWithImpl<$Res>
    implements $CoachStatsCopyWith<$Res> {
  _$CoachStatsCopyWithImpl(this._self, this._then);

  final CoachStats _self;
  final $Res Function(CoachStats) _then;

/// Create a copy of CoachStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalChats = null,Object? totalAudioCalls = null,Object? totalVideoCalls = null,Object? totalSubs = null,Object? statsDay = null,Object? clients = null,Object? chats = null,Object? audioCalls = null,Object? vidoeCalls = null,}) {
  return _then(CoachStats(
totalChats: null == totalChats ? _self.totalChats : totalChats // ignore: cast_nullable_to_non_nullable
as int,totalAudioCalls: null == totalAudioCalls ? _self.totalAudioCalls : totalAudioCalls // ignore: cast_nullable_to_non_nullable
as int,totalVideoCalls: null == totalVideoCalls ? _self.totalVideoCalls : totalVideoCalls // ignore: cast_nullable_to_non_nullable
as int,totalSubs: null == totalSubs ? _self.totalSubs : totalSubs // ignore: cast_nullable_to_non_nullable
as int,statsDay: null == statsDay ? _self.statsDay : statsDay // ignore: cast_nullable_to_non_nullable
as StatsDay,clients: null == clients ? _self.clients : clients // ignore: cast_nullable_to_non_nullable
as int,chats: null == chats ? _self.chats : chats // ignore: cast_nullable_to_non_nullable
as int,audioCalls: null == audioCalls ? _self.audioCalls : audioCalls // ignore: cast_nullable_to_non_nullable
as int,vidoeCalls: null == vidoeCalls ? _self.vidoeCalls : vidoeCalls // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CoachStats].
extension CoachStatsPatterns on CoachStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoachStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoachStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoachStats value)  $default,){
final _that = this;
switch (_that) {
case _CoachStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoachStats value)?  $default,){
final _that = this;
switch (_that) {
case _CoachStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalChats,  int totalAudioCalls,  int totalVideoCalls,  int totalSubs,  StatsDay statsDay,  int clients,  int chats,  int audioCalls,  int vidoeCalls)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoachStats() when $default != null:
return $default(_that.totalChats,_that.totalAudioCalls,_that.totalVideoCalls,_that.totalSubs,_that.statsDay,_that.clients,_that.chats,_that.audioCalls,_that.vidoeCalls);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalChats,  int totalAudioCalls,  int totalVideoCalls,  int totalSubs,  StatsDay statsDay,  int clients,  int chats,  int audioCalls,  int vidoeCalls)  $default,) {final _that = this;
switch (_that) {
case _CoachStats():
return $default(_that.totalChats,_that.totalAudioCalls,_that.totalVideoCalls,_that.totalSubs,_that.statsDay,_that.clients,_that.chats,_that.audioCalls,_that.vidoeCalls);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalChats,  int totalAudioCalls,  int totalVideoCalls,  int totalSubs,  StatsDay statsDay,  int clients,  int chats,  int audioCalls,  int vidoeCalls)?  $default,) {final _that = this;
switch (_that) {
case _CoachStats() when $default != null:
return $default(_that.totalChats,_that.totalAudioCalls,_that.totalVideoCalls,_that.totalSubs,_that.statsDay,_that.clients,_that.chats,_that.audioCalls,_that.vidoeCalls);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CoachStats implements CoachStats {
  const _CoachStats({required this.totalChats, required this.totalAudioCalls, required this.totalVideoCalls, required this.totalSubs, required this.statsDay, required this.clients, required this.chats, required this.audioCalls, required this.vidoeCalls});
  factory _CoachStats.fromJson(Map<String, dynamic> json) => _$CoachStatsFromJson(json);

@override final  int totalChats;
@override final  int totalAudioCalls;
@override final  int totalVideoCalls;
@override final  int totalSubs;
@override final  StatsDay statsDay;
@override final  int clients;
@override final  int chats;
@override final  int audioCalls;
@override final  int vidoeCalls;

/// Create a copy of CoachStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoachStatsCopyWith<_CoachStats> get copyWith => __$CoachStatsCopyWithImpl<_CoachStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CoachStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachStats&&(identical(other.totalChats, totalChats) || other.totalChats == totalChats)&&(identical(other.totalAudioCalls, totalAudioCalls) || other.totalAudioCalls == totalAudioCalls)&&(identical(other.totalVideoCalls, totalVideoCalls) || other.totalVideoCalls == totalVideoCalls)&&(identical(other.totalSubs, totalSubs) || other.totalSubs == totalSubs)&&(identical(other.statsDay, statsDay) || other.statsDay == statsDay)&&(identical(other.clients, clients) || other.clients == clients)&&(identical(other.chats, chats) || other.chats == chats)&&(identical(other.audioCalls, audioCalls) || other.audioCalls == audioCalls)&&(identical(other.vidoeCalls, vidoeCalls) || other.vidoeCalls == vidoeCalls));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalChats,totalAudioCalls,totalVideoCalls,totalSubs,statsDay,clients,chats,audioCalls,vidoeCalls);
}

@override
String toString() {
    return 'CoachStats(totalChats: $totalChats, totalAudioCalls: $totalAudioCalls, totalVideoCalls: $totalVideoCalls, totalSubs: $totalSubs, statsDay: $statsDay, clients: $clients, chats: $chats, audioCalls: $audioCalls, vidoeCalls: $vidoeCalls)';
}


}

/// @nodoc
abstract mixin class _$CoachStatsCopyWith<$Res> implements $CoachStatsCopyWith<$Res> {
  factory _$CoachStatsCopyWith(_CoachStats value, $Res Function(_CoachStats) _then) = __$CoachStatsCopyWithImpl;
@override @useResult
$Res call({
 int totalChats, int totalAudioCalls, int totalVideoCalls, int totalSubs, StatsDay statsDay, int clients, int chats, int audioCalls, int vidoeCalls
});




}
/// @nodoc
class __$CoachStatsCopyWithImpl<$Res>
    implements _$CoachStatsCopyWith<$Res> {
  __$CoachStatsCopyWithImpl(this._self, this._then);

  final _CoachStats _self;
  final $Res Function(_CoachStats) _then;

/// Create a copy of CoachStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalChats = null,Object? totalAudioCalls = null,Object? totalVideoCalls = null,Object? totalSubs = null,Object? statsDay = null,Object? clients = null,Object? chats = null,Object? audioCalls = null,Object? vidoeCalls = null,}) {
  return _then(_CoachStats(
totalChats: null == totalChats ? _self.totalChats : totalChats // ignore: cast_nullable_to_non_nullable
as int,totalAudioCalls: null == totalAudioCalls ? _self.totalAudioCalls : totalAudioCalls // ignore: cast_nullable_to_non_nullable
as int,totalVideoCalls: null == totalVideoCalls ? _self.totalVideoCalls : totalVideoCalls // ignore: cast_nullable_to_non_nullable
as int,totalSubs: null == totalSubs ? _self.totalSubs : totalSubs // ignore: cast_nullable_to_non_nullable
as int,statsDay: null == statsDay ? _self.statsDay : statsDay // ignore: cast_nullable_to_non_nullable
as StatsDay,clients: null == clients ? _self.clients : clients // ignore: cast_nullable_to_non_nullable
as int,chats: null == chats ? _self.chats : chats // ignore: cast_nullable_to_non_nullable
as int,audioCalls: null == audioCalls ? _self.audioCalls : audioCalls // ignore: cast_nullable_to_non_nullable
as int,vidoeCalls: null == vidoeCalls ? _self.vidoeCalls : vidoeCalls // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
