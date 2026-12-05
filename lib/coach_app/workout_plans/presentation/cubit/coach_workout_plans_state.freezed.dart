// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coach_workout_plans_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CoachWorkoutPlansState {

 StateStatus get status; List<CoachPlanSummary> get plans; String? get errorMessage; bool get isMutating; WorkoutPlanNotice? get notice;
/// Create a copy of CoachWorkoutPlansState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoachWorkoutPlansStateCopyWith<CoachWorkoutPlansState> get copyWith => _$CoachWorkoutPlansStateCopyWithImpl<CoachWorkoutPlansState>(this as CoachWorkoutPlansState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CoachWorkoutPlansState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoachWorkoutPlansState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.plans, _this.plans)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage)&&(identical(other.isMutating, _this.isMutating) || other.isMutating == _this.isMutating)&&(identical(other.notice, _this.notice) || other.notice == _this.notice));
}


@override
int get hashCode {
  final _this = this as CoachWorkoutPlansState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.plans),_this.errorMessage,_this.isMutating,_this.notice);
}

@override
String toString() {
  final _this = this as CoachWorkoutPlansState;
  return 'CoachWorkoutPlansState(status: ${_this.status}, plans: ${_this.plans}, errorMessage: ${_this.errorMessage}, isMutating: ${_this.isMutating}, notice: ${_this.notice})';
}


}

/// @nodoc
abstract mixin class $CoachWorkoutPlansStateCopyWith<$Res>  {
  factory $CoachWorkoutPlansStateCopyWith(CoachWorkoutPlansState value, $Res Function(CoachWorkoutPlansState) _then) = _$CoachWorkoutPlansStateCopyWithImpl;
@useResult
$Res call({
 StateStatus status, List<CoachPlanSummary> plans, String? errorMessage, bool isMutating, WorkoutPlanNotice? notice
});




}
/// @nodoc
class _$CoachWorkoutPlansStateCopyWithImpl<$Res>
    implements $CoachWorkoutPlansStateCopyWith<$Res> {
  _$CoachWorkoutPlansStateCopyWithImpl(this._self, this._then);

  final CoachWorkoutPlansState _self;
  final $Res Function(CoachWorkoutPlansState) _then;

/// Create a copy of CoachWorkoutPlansState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? plans = null,Object? errorMessage = freezed,Object? isMutating = null,Object? notice = freezed,}) {
  return _then(CoachWorkoutPlansState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StateStatus,plans: null == plans ? _self.plans : plans // ignore: cast_nullable_to_non_nullable
as List<CoachPlanSummary>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as WorkoutPlanNotice?,
  ));
}

}


/// Adds pattern-matching-related methods to [CoachWorkoutPlansState].
extension CoachWorkoutPlansStatePatterns on CoachWorkoutPlansState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoachWorkoutPlansState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoachWorkoutPlansState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoachWorkoutPlansState value)  $default,){
final _that = this;
switch (_that) {
case _CoachWorkoutPlansState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoachWorkoutPlansState value)?  $default,){
final _that = this;
switch (_that) {
case _CoachWorkoutPlansState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StateStatus status,  List<CoachPlanSummary> plans,  String? errorMessage,  bool isMutating,  WorkoutPlanNotice? notice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoachWorkoutPlansState() when $default != null:
return $default(_that.status,_that.plans,_that.errorMessage,_that.isMutating,_that.notice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StateStatus status,  List<CoachPlanSummary> plans,  String? errorMessage,  bool isMutating,  WorkoutPlanNotice? notice)  $default,) {final _that = this;
switch (_that) {
case _CoachWorkoutPlansState():
return $default(_that.status,_that.plans,_that.errorMessage,_that.isMutating,_that.notice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StateStatus status,  List<CoachPlanSummary> plans,  String? errorMessage,  bool isMutating,  WorkoutPlanNotice? notice)?  $default,) {final _that = this;
switch (_that) {
case _CoachWorkoutPlansState() when $default != null:
return $default(_that.status,_that.plans,_that.errorMessage,_that.isMutating,_that.notice);case _:
  return null;

}
}

}

/// @nodoc


class _CoachWorkoutPlansState implements CoachWorkoutPlansState {
  const _CoachWorkoutPlansState({this.status = StateStatus.loading,  List<CoachPlanSummary> plans = const [], this.errorMessage, this.isMutating = false, this.notice}): _plans = plans;
  

@override@JsonKey() final  StateStatus status;
 final  List<CoachPlanSummary> _plans;
@override@JsonKey() List<CoachPlanSummary> get plans {
  if (_plans is EqualUnmodifiableListView) return _plans;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_plans);
}

@override final  String? errorMessage;
@override@JsonKey() final  bool isMutating;
@override final  WorkoutPlanNotice? notice;

/// Create a copy of CoachWorkoutPlansState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoachWorkoutPlansStateCopyWith<_CoachWorkoutPlansState> get copyWith => __$CoachWorkoutPlansStateCopyWithImpl<_CoachWorkoutPlansState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachWorkoutPlansState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.plans, _plans)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.isMutating, isMutating) || other.isMutating == isMutating)&&(identical(other.notice, notice) || other.notice == notice));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_plans),errorMessage,isMutating,notice);
}

@override
String toString() {
    return 'CoachWorkoutPlansState(status: $status, plans: $plans, errorMessage: $errorMessage, isMutating: $isMutating, notice: $notice)';
}


}

/// @nodoc
abstract mixin class _$CoachWorkoutPlansStateCopyWith<$Res> implements $CoachWorkoutPlansStateCopyWith<$Res> {
  factory _$CoachWorkoutPlansStateCopyWith(_CoachWorkoutPlansState value, $Res Function(_CoachWorkoutPlansState) _then) = __$CoachWorkoutPlansStateCopyWithImpl;
@override @useResult
$Res call({
 StateStatus status, List<CoachPlanSummary> plans, String? errorMessage, bool isMutating, WorkoutPlanNotice? notice
});




}
/// @nodoc
class __$CoachWorkoutPlansStateCopyWithImpl<$Res>
    implements _$CoachWorkoutPlansStateCopyWith<$Res> {
  __$CoachWorkoutPlansStateCopyWithImpl(this._self, this._then);

  final _CoachWorkoutPlansState _self;
  final $Res Function(_CoachWorkoutPlansState) _then;

/// Create a copy of CoachWorkoutPlansState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? plans = null,Object? errorMessage = freezed,Object? isMutating = null,Object? notice = freezed,}) {
  return _then(_CoachWorkoutPlansState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StateStatus,plans: null == plans ? _self._plans : plans // ignore: cast_nullable_to_non_nullable
as List<CoachPlanSummary>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as WorkoutPlanNotice?,
  ));
}


}

/// @nodoc
mixin _$CoachClientPickerState {

 bool get isLoading; List<CoachClient> get clients; Set<String> get selected; String? get errorMessage;
/// Create a copy of CoachClientPickerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoachClientPickerStateCopyWith<CoachClientPickerState> get copyWith => _$CoachClientPickerStateCopyWithImpl<CoachClientPickerState>(this as CoachClientPickerState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CoachClientPickerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoachClientPickerState&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&const DeepCollectionEquality().equals(other.clients, _this.clients)&&const DeepCollectionEquality().equals(other.selected, _this.selected)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as CoachClientPickerState;
  return Object.hash(runtimeType,_this.isLoading,const DeepCollectionEquality().hash(_this.clients),const DeepCollectionEquality().hash(_this.selected),_this.errorMessage);
}

@override
String toString() {
  final _this = this as CoachClientPickerState;
  return 'CoachClientPickerState(isLoading: ${_this.isLoading}, clients: ${_this.clients}, selected: ${_this.selected}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $CoachClientPickerStateCopyWith<$Res>  {
  factory $CoachClientPickerStateCopyWith(CoachClientPickerState value, $Res Function(CoachClientPickerState) _then) = _$CoachClientPickerStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<CoachClient> clients, Set<String> selected, String? errorMessage
});




}
/// @nodoc
class _$CoachClientPickerStateCopyWithImpl<$Res>
    implements $CoachClientPickerStateCopyWith<$Res> {
  _$CoachClientPickerStateCopyWithImpl(this._self, this._then);

  final CoachClientPickerState _self;
  final $Res Function(CoachClientPickerState) _then;

/// Create a copy of CoachClientPickerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? clients = null,Object? selected = null,Object? errorMessage = freezed,}) {
  return _then(CoachClientPickerState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,clients: null == clients ? _self.clients : clients // ignore: cast_nullable_to_non_nullable
as List<CoachClient>,selected: null == selected ? _self.selected : selected // ignore: cast_nullable_to_non_nullable
as Set<String>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CoachClientPickerState].
extension CoachClientPickerStatePatterns on CoachClientPickerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoachClientPickerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoachClientPickerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoachClientPickerState value)  $default,){
final _that = this;
switch (_that) {
case _CoachClientPickerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoachClientPickerState value)?  $default,){
final _that = this;
switch (_that) {
case _CoachClientPickerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<CoachClient> clients,  Set<String> selected,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoachClientPickerState() when $default != null:
return $default(_that.isLoading,_that.clients,_that.selected,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<CoachClient> clients,  Set<String> selected,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CoachClientPickerState():
return $default(_that.isLoading,_that.clients,_that.selected,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<CoachClient> clients,  Set<String> selected,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CoachClientPickerState() when $default != null:
return $default(_that.isLoading,_that.clients,_that.selected,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CoachClientPickerState implements CoachClientPickerState {
  const _CoachClientPickerState({this.isLoading = true,  List<CoachClient> clients = const [],  Set<String> selected = const {}, this.errorMessage}): _clients = clients,_selected = selected;
  

@override@JsonKey() final  bool isLoading;
 final  List<CoachClient> _clients;
@override@JsonKey() List<CoachClient> get clients {
  if (_clients is EqualUnmodifiableListView) return _clients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_clients);
}

 final  Set<String> _selected;
@override@JsonKey() Set<String> get selected {
  if (_selected is EqualUnmodifiableSetView) return _selected;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_selected);
}

@override final  String? errorMessage;

/// Create a copy of CoachClientPickerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoachClientPickerStateCopyWith<_CoachClientPickerState> get copyWith => __$CoachClientPickerStateCopyWithImpl<_CoachClientPickerState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachClientPickerState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.clients, _clients)&&const DeepCollectionEquality().equals(other.selected, _selected)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_clients),const DeepCollectionEquality().hash(_selected),errorMessage);
}

@override
String toString() {
    return 'CoachClientPickerState(isLoading: $isLoading, clients: $clients, selected: $selected, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CoachClientPickerStateCopyWith<$Res> implements $CoachClientPickerStateCopyWith<$Res> {
  factory _$CoachClientPickerStateCopyWith(_CoachClientPickerState value, $Res Function(_CoachClientPickerState) _then) = __$CoachClientPickerStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<CoachClient> clients, Set<String> selected, String? errorMessage
});




}
/// @nodoc
class __$CoachClientPickerStateCopyWithImpl<$Res>
    implements _$CoachClientPickerStateCopyWith<$Res> {
  __$CoachClientPickerStateCopyWithImpl(this._self, this._then);

  final _CoachClientPickerState _self;
  final $Res Function(_CoachClientPickerState) _then;

/// Create a copy of CoachClientPickerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? clients = null,Object? selected = null,Object? errorMessage = freezed,}) {
  return _then(_CoachClientPickerState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,clients: null == clients ? _self._clients : clients // ignore: cast_nullable_to_non_nullable
as List<CoachClient>,selected: null == selected ? _self._selected : selected // ignore: cast_nullable_to_non_nullable
as Set<String>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$CoachWorkoutPlanEditorState {

 CoachPlanDraft get draft; List<(String, String,)> get categories; List<String> get assignTo; bool get isSaving; bool get isUploading; bool get didSave; WorkoutPlanNotice? get notice;
/// Create a copy of CoachWorkoutPlanEditorState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoachWorkoutPlanEditorStateCopyWith<CoachWorkoutPlanEditorState> get copyWith => _$CoachWorkoutPlanEditorStateCopyWithImpl<CoachWorkoutPlanEditorState>(this as CoachWorkoutPlanEditorState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CoachWorkoutPlanEditorState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoachWorkoutPlanEditorState&&(identical(other.draft, _this.draft) || other.draft == _this.draft)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&const DeepCollectionEquality().equals(other.assignTo, _this.assignTo)&&(identical(other.isSaving, _this.isSaving) || other.isSaving == _this.isSaving)&&(identical(other.isUploading, _this.isUploading) || other.isUploading == _this.isUploading)&&(identical(other.didSave, _this.didSave) || other.didSave == _this.didSave)&&(identical(other.notice, _this.notice) || other.notice == _this.notice));
}


@override
int get hashCode {
  final _this = this as CoachWorkoutPlanEditorState;
  return Object.hash(runtimeType,_this.draft,const DeepCollectionEquality().hash(_this.categories),const DeepCollectionEquality().hash(_this.assignTo),_this.isSaving,_this.isUploading,_this.didSave,_this.notice);
}

@override
String toString() {
  final _this = this as CoachWorkoutPlanEditorState;
  return 'CoachWorkoutPlanEditorState(draft: ${_this.draft}, categories: ${_this.categories}, assignTo: ${_this.assignTo}, isSaving: ${_this.isSaving}, isUploading: ${_this.isUploading}, didSave: ${_this.didSave}, notice: ${_this.notice})';
}


}

/// @nodoc
abstract mixin class $CoachWorkoutPlanEditorStateCopyWith<$Res>  {
  factory $CoachWorkoutPlanEditorStateCopyWith(CoachWorkoutPlanEditorState value, $Res Function(CoachWorkoutPlanEditorState) _then) = _$CoachWorkoutPlanEditorStateCopyWithImpl;
@useResult
$Res call({
 CoachPlanDraft draft, List<(String, String,)> categories, List<String> assignTo, bool isSaving, bool isUploading, bool didSave, WorkoutPlanNotice? notice
});


$CoachPlanDraftCopyWith<$Res> get draft;

}
/// @nodoc
class _$CoachWorkoutPlanEditorStateCopyWithImpl<$Res>
    implements $CoachWorkoutPlanEditorStateCopyWith<$Res> {
  _$CoachWorkoutPlanEditorStateCopyWithImpl(this._self, this._then);

  final CoachWorkoutPlanEditorState _self;
  final $Res Function(CoachWorkoutPlanEditorState) _then;

/// Create a copy of CoachWorkoutPlanEditorState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? draft = null,Object? categories = null,Object? assignTo = null,Object? isSaving = null,Object? isUploading = null,Object? didSave = null,Object? notice = freezed,}) {
  return _then(CoachWorkoutPlanEditorState(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as CoachPlanDraft,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<(String, String,)>,assignTo: null == assignTo ? _self.assignTo : assignTo // ignore: cast_nullable_to_non_nullable
as List<String>,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,isUploading: null == isUploading ? _self.isUploading : isUploading // ignore: cast_nullable_to_non_nullable
as bool,didSave: null == didSave ? _self.didSave : didSave // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as WorkoutPlanNotice?,
  ));
}
/// Create a copy of CoachWorkoutPlanEditorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoachPlanDraftCopyWith<$Res> get draft {
  
  return $CoachPlanDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}


/// Adds pattern-matching-related methods to [CoachWorkoutPlanEditorState].
extension CoachWorkoutPlanEditorStatePatterns on CoachWorkoutPlanEditorState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoachWorkoutPlanEditorState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoachWorkoutPlanEditorState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoachWorkoutPlanEditorState value)  $default,){
final _that = this;
switch (_that) {
case _CoachWorkoutPlanEditorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoachWorkoutPlanEditorState value)?  $default,){
final _that = this;
switch (_that) {
case _CoachWorkoutPlanEditorState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CoachPlanDraft draft,  List<(String, String,)> categories,  List<String> assignTo,  bool isSaving,  bool isUploading,  bool didSave,  WorkoutPlanNotice? notice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoachWorkoutPlanEditorState() when $default != null:
return $default(_that.draft,_that.categories,_that.assignTo,_that.isSaving,_that.isUploading,_that.didSave,_that.notice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CoachPlanDraft draft,  List<(String, String,)> categories,  List<String> assignTo,  bool isSaving,  bool isUploading,  bool didSave,  WorkoutPlanNotice? notice)  $default,) {final _that = this;
switch (_that) {
case _CoachWorkoutPlanEditorState():
return $default(_that.draft,_that.categories,_that.assignTo,_that.isSaving,_that.isUploading,_that.didSave,_that.notice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CoachPlanDraft draft,  List<(String, String,)> categories,  List<String> assignTo,  bool isSaving,  bool isUploading,  bool didSave,  WorkoutPlanNotice? notice)?  $default,) {final _that = this;
switch (_that) {
case _CoachWorkoutPlanEditorState() when $default != null:
return $default(_that.draft,_that.categories,_that.assignTo,_that.isSaving,_that.isUploading,_that.didSave,_that.notice);case _:
  return null;

}
}

}

/// @nodoc


class _CoachWorkoutPlanEditorState implements CoachWorkoutPlanEditorState {
  const _CoachWorkoutPlanEditorState({required this.draft,  List<(String, String,)> categories = const [],  List<String> assignTo = const [], this.isSaving = false, this.isUploading = false, this.didSave = false, this.notice}): _categories = categories,_assignTo = assignTo;
  

@override final  CoachPlanDraft draft;
 final  List<(String, String,)> _categories;
@override@JsonKey() List<(String, String,)> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

 final  List<String> _assignTo;
@override@JsonKey() List<String> get assignTo {
  if (_assignTo is EqualUnmodifiableListView) return _assignTo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_assignTo);
}

@override@JsonKey() final  bool isSaving;
@override@JsonKey() final  bool isUploading;
@override@JsonKey() final  bool didSave;
@override final  WorkoutPlanNotice? notice;

/// Create a copy of CoachWorkoutPlanEditorState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoachWorkoutPlanEditorStateCopyWith<_CoachWorkoutPlanEditorState> get copyWith => __$CoachWorkoutPlanEditorStateCopyWithImpl<_CoachWorkoutPlanEditorState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachWorkoutPlanEditorState&&(identical(other.draft, draft) || other.draft == draft)&&const DeepCollectionEquality().equals(other.categories, _categories)&&const DeepCollectionEquality().equals(other.assignTo, _assignTo)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.isUploading, isUploading) || other.isUploading == isUploading)&&(identical(other.didSave, didSave) || other.didSave == didSave)&&(identical(other.notice, notice) || other.notice == notice));
}


@override
int get hashCode {
    return Object.hash(runtimeType,draft,const DeepCollectionEquality().hash(_categories),const DeepCollectionEquality().hash(_assignTo),isSaving,isUploading,didSave,notice);
}

@override
String toString() {
    return 'CoachWorkoutPlanEditorState(draft: $draft, categories: $categories, assignTo: $assignTo, isSaving: $isSaving, isUploading: $isUploading, didSave: $didSave, notice: $notice)';
}


}

/// @nodoc
abstract mixin class _$CoachWorkoutPlanEditorStateCopyWith<$Res> implements $CoachWorkoutPlanEditorStateCopyWith<$Res> {
  factory _$CoachWorkoutPlanEditorStateCopyWith(_CoachWorkoutPlanEditorState value, $Res Function(_CoachWorkoutPlanEditorState) _then) = __$CoachWorkoutPlanEditorStateCopyWithImpl;
@override @useResult
$Res call({
 CoachPlanDraft draft, List<(String, String,)> categories, List<String> assignTo, bool isSaving, bool isUploading, bool didSave, WorkoutPlanNotice? notice
});


@override $CoachPlanDraftCopyWith<$Res> get draft;

}
/// @nodoc
class __$CoachWorkoutPlanEditorStateCopyWithImpl<$Res>
    implements _$CoachWorkoutPlanEditorStateCopyWith<$Res> {
  __$CoachWorkoutPlanEditorStateCopyWithImpl(this._self, this._then);

  final _CoachWorkoutPlanEditorState _self;
  final $Res Function(_CoachWorkoutPlanEditorState) _then;

/// Create a copy of CoachWorkoutPlanEditorState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? draft = null,Object? categories = null,Object? assignTo = null,Object? isSaving = null,Object? isUploading = null,Object? didSave = null,Object? notice = freezed,}) {
  return _then(_CoachWorkoutPlanEditorState(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as CoachPlanDraft,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<(String, String,)>,assignTo: null == assignTo ? _self._assignTo : assignTo // ignore: cast_nullable_to_non_nullable
as List<String>,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,isUploading: null == isUploading ? _self.isUploading : isUploading // ignore: cast_nullable_to_non_nullable
as bool,didSave: null == didSave ? _self.didSave : didSave // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as WorkoutPlanNotice?,
  ));
}

/// Create a copy of CoachWorkoutPlanEditorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoachPlanDraftCopyWith<$Res> get draft {
  
  return $CoachPlanDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}

// dart format on
