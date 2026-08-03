// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_preset.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DevicePreset {

 String get id; DeviceType get type; DeviceOrientation get orientation; String get sizeLabel; int get width; int get height; String get knownDevices;
/// Create a copy of DevicePreset
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DevicePresetCopyWith<DevicePreset> get copyWith => _$DevicePresetCopyWithImpl<DevicePreset>(this as DevicePreset, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DevicePreset&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.orientation, orientation) || other.orientation == orientation)&&(identical(other.sizeLabel, sizeLabel) || other.sizeLabel == sizeLabel)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.knownDevices, knownDevices) || other.knownDevices == knownDevices));
}


@override
int get hashCode => Object.hash(runtimeType,id,type,orientation,sizeLabel,width,height,knownDevices);

@override
String toString() {
  return 'DevicePreset(id: $id, type: $type, orientation: $orientation, sizeLabel: $sizeLabel, width: $width, height: $height, knownDevices: $knownDevices)';
}


}

/// @nodoc
abstract mixin class $DevicePresetCopyWith<$Res>  {
  factory $DevicePresetCopyWith(DevicePreset value, $Res Function(DevicePreset) _then) = _$DevicePresetCopyWithImpl;
@useResult
$Res call({
 String id, DeviceType type, DeviceOrientation orientation, String sizeLabel, int width, int height, String knownDevices
});




}
/// @nodoc
class _$DevicePresetCopyWithImpl<$Res>
    implements $DevicePresetCopyWith<$Res> {
  _$DevicePresetCopyWithImpl(this._self, this._then);

  final DevicePreset _self;
  final $Res Function(DevicePreset) _then;

/// Create a copy of DevicePreset
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? orientation = null,Object? sizeLabel = null,Object? width = null,Object? height = null,Object? knownDevices = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as DeviceType,orientation: null == orientation ? _self.orientation : orientation // ignore: cast_nullable_to_non_nullable
as DeviceOrientation,sizeLabel: null == sizeLabel ? _self.sizeLabel : sizeLabel // ignore: cast_nullable_to_non_nullable
as String,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,knownDevices: null == knownDevices ? _self.knownDevices : knownDevices // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DevicePreset].
extension DevicePresetPatterns on DevicePreset {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DevicePreset value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DevicePreset() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DevicePreset value)  $default,){
final _that = this;
switch (_that) {
case _DevicePreset():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DevicePreset value)?  $default,){
final _that = this;
switch (_that) {
case _DevicePreset() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DeviceType type,  DeviceOrientation orientation,  String sizeLabel,  int width,  int height,  String knownDevices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DevicePreset() when $default != null:
return $default(_that.id,_that.type,_that.orientation,_that.sizeLabel,_that.width,_that.height,_that.knownDevices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DeviceType type,  DeviceOrientation orientation,  String sizeLabel,  int width,  int height,  String knownDevices)  $default,) {final _that = this;
switch (_that) {
case _DevicePreset():
return $default(_that.id,_that.type,_that.orientation,_that.sizeLabel,_that.width,_that.height,_that.knownDevices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DeviceType type,  DeviceOrientation orientation,  String sizeLabel,  int width,  int height,  String knownDevices)?  $default,) {final _that = this;
switch (_that) {
case _DevicePreset() when $default != null:
return $default(_that.id,_that.type,_that.orientation,_that.sizeLabel,_that.width,_that.height,_that.knownDevices);case _:
  return null;

}
}

}

/// @nodoc


class _DevicePreset extends DevicePreset {
  const _DevicePreset({required this.id, required this.type, required this.orientation, required this.sizeLabel, required this.width, required this.height, required this.knownDevices}): super._();
  

@override final  String id;
@override final  DeviceType type;
@override final  DeviceOrientation orientation;
@override final  String sizeLabel;
@override final  int width;
@override final  int height;
@override final  String knownDevices;

/// Create a copy of DevicePreset
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DevicePresetCopyWith<_DevicePreset> get copyWith => __$DevicePresetCopyWithImpl<_DevicePreset>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DevicePreset&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.orientation, orientation) || other.orientation == orientation)&&(identical(other.sizeLabel, sizeLabel) || other.sizeLabel == sizeLabel)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.knownDevices, knownDevices) || other.knownDevices == knownDevices));
}


@override
int get hashCode => Object.hash(runtimeType,id,type,orientation,sizeLabel,width,height,knownDevices);

@override
String toString() {
  return 'DevicePreset(id: $id, type: $type, orientation: $orientation, sizeLabel: $sizeLabel, width: $width, height: $height, knownDevices: $knownDevices)';
}


}

/// @nodoc
abstract mixin class _$DevicePresetCopyWith<$Res> implements $DevicePresetCopyWith<$Res> {
  factory _$DevicePresetCopyWith(_DevicePreset value, $Res Function(_DevicePreset) _then) = __$DevicePresetCopyWithImpl;
@override @useResult
$Res call({
 String id, DeviceType type, DeviceOrientation orientation, String sizeLabel, int width, int height, String knownDevices
});




}
/// @nodoc
class __$DevicePresetCopyWithImpl<$Res>
    implements _$DevicePresetCopyWith<$Res> {
  __$DevicePresetCopyWithImpl(this._self, this._then);

  final _DevicePreset _self;
  final $Res Function(_DevicePreset) _then;

/// Create a copy of DevicePreset
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? orientation = null,Object? sizeLabel = null,Object? width = null,Object? height = null,Object? knownDevices = null,}) {
  return _then(_DevicePreset(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as DeviceType,orientation: null == orientation ? _self.orientation : orientation // ignore: cast_nullable_to_non_nullable
as DeviceOrientation,sizeLabel: null == sizeLabel ? _self.sizeLabel : sizeLabel // ignore: cast_nullable_to_non_nullable
as String,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,knownDevices: null == knownDevices ? _self.knownDevices : knownDevices // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
