// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_shell_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppShellState {

 int get focusedIndex; UpdateCheckStatus get updateCheckStatus; UpdateInfo? get updateInfo; String? get updateError;
/// Create a copy of AppShellState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppShellStateCopyWith<AppShellState> get copyWith => _$AppShellStateCopyWithImpl<AppShellState>(this as AppShellState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppShellState&&(identical(other.focusedIndex, focusedIndex) || other.focusedIndex == focusedIndex)&&(identical(other.updateCheckStatus, updateCheckStatus) || other.updateCheckStatus == updateCheckStatus)&&(identical(other.updateInfo, updateInfo) || other.updateInfo == updateInfo)&&(identical(other.updateError, updateError) || other.updateError == updateError));
}


@override
int get hashCode => Object.hash(runtimeType,focusedIndex,updateCheckStatus,updateInfo,updateError);

@override
String toString() {
  return 'AppShellState(focusedIndex: $focusedIndex, updateCheckStatus: $updateCheckStatus, updateInfo: $updateInfo, updateError: $updateError)';
}


}

/// @nodoc
abstract mixin class $AppShellStateCopyWith<$Res>  {
  factory $AppShellStateCopyWith(AppShellState value, $Res Function(AppShellState) _then) = _$AppShellStateCopyWithImpl;
@useResult
$Res call({
 int focusedIndex, UpdateCheckStatus updateCheckStatus, UpdateInfo? updateInfo, String? updateError
});


$UpdateInfoCopyWith<$Res>? get updateInfo;

}
/// @nodoc
class _$AppShellStateCopyWithImpl<$Res>
    implements $AppShellStateCopyWith<$Res> {
  _$AppShellStateCopyWithImpl(this._self, this._then);

  final AppShellState _self;
  final $Res Function(AppShellState) _then;

/// Create a copy of AppShellState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? focusedIndex = null,Object? updateCheckStatus = null,Object? updateInfo = freezed,Object? updateError = freezed,}) {
  return _then(_self.copyWith(
focusedIndex: null == focusedIndex ? _self.focusedIndex : focusedIndex // ignore: cast_nullable_to_non_nullable
as int,updateCheckStatus: null == updateCheckStatus ? _self.updateCheckStatus : updateCheckStatus // ignore: cast_nullable_to_non_nullable
as UpdateCheckStatus,updateInfo: freezed == updateInfo ? _self.updateInfo : updateInfo // ignore: cast_nullable_to_non_nullable
as UpdateInfo?,updateError: freezed == updateError ? _self.updateError : updateError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of AppShellState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UpdateInfoCopyWith<$Res>? get updateInfo {
    if (_self.updateInfo == null) {
    return null;
  }

  return $UpdateInfoCopyWith<$Res>(_self.updateInfo!, (value) {
    return _then(_self.copyWith(updateInfo: value));
  });
}
}


/// Adds pattern-matching-related methods to [AppShellState].
extension AppShellStatePatterns on AppShellState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppShellState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppShellState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppShellState value)  $default,){
final _that = this;
switch (_that) {
case _AppShellState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppShellState value)?  $default,){
final _that = this;
switch (_that) {
case _AppShellState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int focusedIndex,  UpdateCheckStatus updateCheckStatus,  UpdateInfo? updateInfo,  String? updateError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppShellState() when $default != null:
return $default(_that.focusedIndex,_that.updateCheckStatus,_that.updateInfo,_that.updateError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int focusedIndex,  UpdateCheckStatus updateCheckStatus,  UpdateInfo? updateInfo,  String? updateError)  $default,) {final _that = this;
switch (_that) {
case _AppShellState():
return $default(_that.focusedIndex,_that.updateCheckStatus,_that.updateInfo,_that.updateError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int focusedIndex,  UpdateCheckStatus updateCheckStatus,  UpdateInfo? updateInfo,  String? updateError)?  $default,) {final _that = this;
switch (_that) {
case _AppShellState() when $default != null:
return $default(_that.focusedIndex,_that.updateCheckStatus,_that.updateInfo,_that.updateError);case _:
  return null;

}
}

}

/// @nodoc


class _AppShellState extends AppShellState {
  const _AppShellState({required this.focusedIndex, required this.updateCheckStatus, this.updateInfo, this.updateError}): super._();
  

@override final  int focusedIndex;
@override final  UpdateCheckStatus updateCheckStatus;
@override final  UpdateInfo? updateInfo;
@override final  String? updateError;

/// Create a copy of AppShellState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppShellStateCopyWith<_AppShellState> get copyWith => __$AppShellStateCopyWithImpl<_AppShellState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppShellState&&(identical(other.focusedIndex, focusedIndex) || other.focusedIndex == focusedIndex)&&(identical(other.updateCheckStatus, updateCheckStatus) || other.updateCheckStatus == updateCheckStatus)&&(identical(other.updateInfo, updateInfo) || other.updateInfo == updateInfo)&&(identical(other.updateError, updateError) || other.updateError == updateError));
}


@override
int get hashCode => Object.hash(runtimeType,focusedIndex,updateCheckStatus,updateInfo,updateError);

@override
String toString() {
  return 'AppShellState(focusedIndex: $focusedIndex, updateCheckStatus: $updateCheckStatus, updateInfo: $updateInfo, updateError: $updateError)';
}


}

/// @nodoc
abstract mixin class _$AppShellStateCopyWith<$Res> implements $AppShellStateCopyWith<$Res> {
  factory _$AppShellStateCopyWith(_AppShellState value, $Res Function(_AppShellState) _then) = __$AppShellStateCopyWithImpl;
@override @useResult
$Res call({
 int focusedIndex, UpdateCheckStatus updateCheckStatus, UpdateInfo? updateInfo, String? updateError
});


@override $UpdateInfoCopyWith<$Res>? get updateInfo;

}
/// @nodoc
class __$AppShellStateCopyWithImpl<$Res>
    implements _$AppShellStateCopyWith<$Res> {
  __$AppShellStateCopyWithImpl(this._self, this._then);

  final _AppShellState _self;
  final $Res Function(_AppShellState) _then;

/// Create a copy of AppShellState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? focusedIndex = null,Object? updateCheckStatus = null,Object? updateInfo = freezed,Object? updateError = freezed,}) {
  return _then(_AppShellState(
focusedIndex: null == focusedIndex ? _self.focusedIndex : focusedIndex // ignore: cast_nullable_to_non_nullable
as int,updateCheckStatus: null == updateCheckStatus ? _self.updateCheckStatus : updateCheckStatus // ignore: cast_nullable_to_non_nullable
as UpdateCheckStatus,updateInfo: freezed == updateInfo ? _self.updateInfo : updateInfo // ignore: cast_nullable_to_non_nullable
as UpdateInfo?,updateError: freezed == updateError ? _self.updateError : updateError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of AppShellState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UpdateInfoCopyWith<$Res>? get updateInfo {
    if (_self.updateInfo == null) {
    return null;
  }

  return $UpdateInfoCopyWith<$Res>(_self.updateInfo!, (value) {
    return _then(_self.copyWith(updateInfo: value));
  });
}
}

// dart format on
