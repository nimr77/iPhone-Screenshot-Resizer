// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'resize_target.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ResizeTarget {

 DevicePreset get preset; ResizeFit get fitMode; MockupStyle get mockupStyle;
/// Create a copy of ResizeTarget
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResizeTargetCopyWith<ResizeTarget> get copyWith => _$ResizeTargetCopyWithImpl<ResizeTarget>(this as ResizeTarget, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResizeTarget&&(identical(other.preset, preset) || other.preset == preset)&&(identical(other.fitMode, fitMode) || other.fitMode == fitMode)&&(identical(other.mockupStyle, mockupStyle) || other.mockupStyle == mockupStyle));
}


@override
int get hashCode => Object.hash(runtimeType,preset,fitMode,mockupStyle);

@override
String toString() {
  return 'ResizeTarget(preset: $preset, fitMode: $fitMode, mockupStyle: $mockupStyle)';
}


}

/// @nodoc
abstract mixin class $ResizeTargetCopyWith<$Res>  {
  factory $ResizeTargetCopyWith(ResizeTarget value, $Res Function(ResizeTarget) _then) = _$ResizeTargetCopyWithImpl;
@useResult
$Res call({
 DevicePreset preset, ResizeFit fitMode, MockupStyle mockupStyle
});


$DevicePresetCopyWith<$Res> get preset;

}
/// @nodoc
class _$ResizeTargetCopyWithImpl<$Res>
    implements $ResizeTargetCopyWith<$Res> {
  _$ResizeTargetCopyWithImpl(this._self, this._then);

  final ResizeTarget _self;
  final $Res Function(ResizeTarget) _then;

/// Create a copy of ResizeTarget
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preset = null,Object? fitMode = null,Object? mockupStyle = null,}) {
  return _then(_self.copyWith(
preset: null == preset ? _self.preset : preset // ignore: cast_nullable_to_non_nullable
as DevicePreset,fitMode: null == fitMode ? _self.fitMode : fitMode // ignore: cast_nullable_to_non_nullable
as ResizeFit,mockupStyle: null == mockupStyle ? _self.mockupStyle : mockupStyle // ignore: cast_nullable_to_non_nullable
as MockupStyle,
  ));
}
/// Create a copy of ResizeTarget
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DevicePresetCopyWith<$Res> get preset {
  
  return $DevicePresetCopyWith<$Res>(_self.preset, (value) {
    return _then(_self.copyWith(preset: value));
  });
}
}


/// Adds pattern-matching-related methods to [ResizeTarget].
extension ResizeTargetPatterns on ResizeTarget {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResizeTarget value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResizeTarget() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResizeTarget value)  $default,){
final _that = this;
switch (_that) {
case _ResizeTarget():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResizeTarget value)?  $default,){
final _that = this;
switch (_that) {
case _ResizeTarget() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DevicePreset preset,  ResizeFit fitMode,  MockupStyle mockupStyle)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResizeTarget() when $default != null:
return $default(_that.preset,_that.fitMode,_that.mockupStyle);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DevicePreset preset,  ResizeFit fitMode,  MockupStyle mockupStyle)  $default,) {final _that = this;
switch (_that) {
case _ResizeTarget():
return $default(_that.preset,_that.fitMode,_that.mockupStyle);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DevicePreset preset,  ResizeFit fitMode,  MockupStyle mockupStyle)?  $default,) {final _that = this;
switch (_that) {
case _ResizeTarget() when $default != null:
return $default(_that.preset,_that.fitMode,_that.mockupStyle);case _:
  return null;

}
}

}

/// @nodoc


class _ResizeTarget extends ResizeTarget {
  const _ResizeTarget({required this.preset, required this.fitMode, required this.mockupStyle}): super._();
  

@override final  DevicePreset preset;
@override final  ResizeFit fitMode;
@override final  MockupStyle mockupStyle;

/// Create a copy of ResizeTarget
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResizeTargetCopyWith<_ResizeTarget> get copyWith => __$ResizeTargetCopyWithImpl<_ResizeTarget>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResizeTarget&&(identical(other.preset, preset) || other.preset == preset)&&(identical(other.fitMode, fitMode) || other.fitMode == fitMode)&&(identical(other.mockupStyle, mockupStyle) || other.mockupStyle == mockupStyle));
}


@override
int get hashCode => Object.hash(runtimeType,preset,fitMode,mockupStyle);

@override
String toString() {
  return 'ResizeTarget(preset: $preset, fitMode: $fitMode, mockupStyle: $mockupStyle)';
}


}

/// @nodoc
abstract mixin class _$ResizeTargetCopyWith<$Res> implements $ResizeTargetCopyWith<$Res> {
  factory _$ResizeTargetCopyWith(_ResizeTarget value, $Res Function(_ResizeTarget) _then) = __$ResizeTargetCopyWithImpl;
@override @useResult
$Res call({
 DevicePreset preset, ResizeFit fitMode, MockupStyle mockupStyle
});


@override $DevicePresetCopyWith<$Res> get preset;

}
/// @nodoc
class __$ResizeTargetCopyWithImpl<$Res>
    implements _$ResizeTargetCopyWith<$Res> {
  __$ResizeTargetCopyWithImpl(this._self, this._then);

  final _ResizeTarget _self;
  final $Res Function(_ResizeTarget) _then;

/// Create a copy of ResizeTarget
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preset = null,Object? fitMode = null,Object? mockupStyle = null,}) {
  return _then(_ResizeTarget(
preset: null == preset ? _self.preset : preset // ignore: cast_nullable_to_non_nullable
as DevicePreset,fitMode: null == fitMode ? _self.fitMode : fitMode // ignore: cast_nullable_to_non_nullable
as ResizeFit,mockupStyle: null == mockupStyle ? _self.mockupStyle : mockupStyle // ignore: cast_nullable_to_non_nullable
as MockupStyle,
  ));
}

/// Create a copy of ResizeTarget
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DevicePresetCopyWith<$Res> get preset {
  
  return $DevicePresetCopyWith<$Res>(_self.preset, (value) {
    return _then(_self.copyWith(preset: value));
  });
}
}

// dart format on
