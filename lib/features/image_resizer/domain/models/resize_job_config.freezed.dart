// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'resize_job_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ResizeJobConfig {

 String get sourceFolder; String get outputFolder; List<ImageAsset> get images; List<DevicePreset> get targets; ResizeFit get fitMode; MockupStyle get mockupStyle; OutputImageFormat get outputFormat;
/// Create a copy of ResizeJobConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResizeJobConfigCopyWith<ResizeJobConfig> get copyWith => _$ResizeJobConfigCopyWithImpl<ResizeJobConfig>(this as ResizeJobConfig, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResizeJobConfig&&(identical(other.sourceFolder, sourceFolder) || other.sourceFolder == sourceFolder)&&(identical(other.outputFolder, outputFolder) || other.outputFolder == outputFolder)&&const DeepCollectionEquality().equals(other.images, images)&&const DeepCollectionEquality().equals(other.targets, targets)&&(identical(other.fitMode, fitMode) || other.fitMode == fitMode)&&(identical(other.mockupStyle, mockupStyle) || other.mockupStyle == mockupStyle)&&(identical(other.outputFormat, outputFormat) || other.outputFormat == outputFormat));
}


@override
int get hashCode => Object.hash(runtimeType,sourceFolder,outputFolder,const DeepCollectionEquality().hash(images),const DeepCollectionEquality().hash(targets),fitMode,mockupStyle,outputFormat);

@override
String toString() {
  return 'ResizeJobConfig(sourceFolder: $sourceFolder, outputFolder: $outputFolder, images: $images, targets: $targets, fitMode: $fitMode, mockupStyle: $mockupStyle, outputFormat: $outputFormat)';
}


}

/// @nodoc
abstract mixin class $ResizeJobConfigCopyWith<$Res>  {
  factory $ResizeJobConfigCopyWith(ResizeJobConfig value, $Res Function(ResizeJobConfig) _then) = _$ResizeJobConfigCopyWithImpl;
@useResult
$Res call({
 String sourceFolder, String outputFolder, List<ImageAsset> images, List<DevicePreset> targets, ResizeFit fitMode, MockupStyle mockupStyle, OutputImageFormat outputFormat
});




}
/// @nodoc
class _$ResizeJobConfigCopyWithImpl<$Res>
    implements $ResizeJobConfigCopyWith<$Res> {
  _$ResizeJobConfigCopyWithImpl(this._self, this._then);

  final ResizeJobConfig _self;
  final $Res Function(ResizeJobConfig) _then;

/// Create a copy of ResizeJobConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sourceFolder = null,Object? outputFolder = null,Object? images = null,Object? targets = null,Object? fitMode = null,Object? mockupStyle = null,Object? outputFormat = null,}) {
  return _then(_self.copyWith(
sourceFolder: null == sourceFolder ? _self.sourceFolder : sourceFolder // ignore: cast_nullable_to_non_nullable
as String,outputFolder: null == outputFolder ? _self.outputFolder : outputFolder // ignore: cast_nullable_to_non_nullable
as String,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<ImageAsset>,targets: null == targets ? _self.targets : targets // ignore: cast_nullable_to_non_nullable
as List<DevicePreset>,fitMode: null == fitMode ? _self.fitMode : fitMode // ignore: cast_nullable_to_non_nullable
as ResizeFit,mockupStyle: null == mockupStyle ? _self.mockupStyle : mockupStyle // ignore: cast_nullable_to_non_nullable
as MockupStyle,outputFormat: null == outputFormat ? _self.outputFormat : outputFormat // ignore: cast_nullable_to_non_nullable
as OutputImageFormat,
  ));
}

}


/// Adds pattern-matching-related methods to [ResizeJobConfig].
extension ResizeJobConfigPatterns on ResizeJobConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResizeJobConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResizeJobConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResizeJobConfig value)  $default,){
final _that = this;
switch (_that) {
case _ResizeJobConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResizeJobConfig value)?  $default,){
final _that = this;
switch (_that) {
case _ResizeJobConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sourceFolder,  String outputFolder,  List<ImageAsset> images,  List<DevicePreset> targets,  ResizeFit fitMode,  MockupStyle mockupStyle,  OutputImageFormat outputFormat)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResizeJobConfig() when $default != null:
return $default(_that.sourceFolder,_that.outputFolder,_that.images,_that.targets,_that.fitMode,_that.mockupStyle,_that.outputFormat);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sourceFolder,  String outputFolder,  List<ImageAsset> images,  List<DevicePreset> targets,  ResizeFit fitMode,  MockupStyle mockupStyle,  OutputImageFormat outputFormat)  $default,) {final _that = this;
switch (_that) {
case _ResizeJobConfig():
return $default(_that.sourceFolder,_that.outputFolder,_that.images,_that.targets,_that.fitMode,_that.mockupStyle,_that.outputFormat);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sourceFolder,  String outputFolder,  List<ImageAsset> images,  List<DevicePreset> targets,  ResizeFit fitMode,  MockupStyle mockupStyle,  OutputImageFormat outputFormat)?  $default,) {final _that = this;
switch (_that) {
case _ResizeJobConfig() when $default != null:
return $default(_that.sourceFolder,_that.outputFolder,_that.images,_that.targets,_that.fitMode,_that.mockupStyle,_that.outputFormat);case _:
  return null;

}
}

}

/// @nodoc


class _ResizeJobConfig extends ResizeJobConfig {
  const _ResizeJobConfig({required this.sourceFolder, required this.outputFolder, required final  List<ImageAsset> images, required final  List<DevicePreset> targets, required this.fitMode, required this.mockupStyle, required this.outputFormat}): _images = images,_targets = targets,super._();
  

@override final  String sourceFolder;
@override final  String outputFolder;
 final  List<ImageAsset> _images;
@override List<ImageAsset> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}

 final  List<DevicePreset> _targets;
@override List<DevicePreset> get targets {
  if (_targets is EqualUnmodifiableListView) return _targets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_targets);
}

@override final  ResizeFit fitMode;
@override final  MockupStyle mockupStyle;
@override final  OutputImageFormat outputFormat;

/// Create a copy of ResizeJobConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResizeJobConfigCopyWith<_ResizeJobConfig> get copyWith => __$ResizeJobConfigCopyWithImpl<_ResizeJobConfig>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResizeJobConfig&&(identical(other.sourceFolder, sourceFolder) || other.sourceFolder == sourceFolder)&&(identical(other.outputFolder, outputFolder) || other.outputFolder == outputFolder)&&const DeepCollectionEquality().equals(other._images, _images)&&const DeepCollectionEquality().equals(other._targets, _targets)&&(identical(other.fitMode, fitMode) || other.fitMode == fitMode)&&(identical(other.mockupStyle, mockupStyle) || other.mockupStyle == mockupStyle)&&(identical(other.outputFormat, outputFormat) || other.outputFormat == outputFormat));
}


@override
int get hashCode => Object.hash(runtimeType,sourceFolder,outputFolder,const DeepCollectionEquality().hash(_images),const DeepCollectionEquality().hash(_targets),fitMode,mockupStyle,outputFormat);

@override
String toString() {
  return 'ResizeJobConfig(sourceFolder: $sourceFolder, outputFolder: $outputFolder, images: $images, targets: $targets, fitMode: $fitMode, mockupStyle: $mockupStyle, outputFormat: $outputFormat)';
}


}

/// @nodoc
abstract mixin class _$ResizeJobConfigCopyWith<$Res> implements $ResizeJobConfigCopyWith<$Res> {
  factory _$ResizeJobConfigCopyWith(_ResizeJobConfig value, $Res Function(_ResizeJobConfig) _then) = __$ResizeJobConfigCopyWithImpl;
@override @useResult
$Res call({
 String sourceFolder, String outputFolder, List<ImageAsset> images, List<DevicePreset> targets, ResizeFit fitMode, MockupStyle mockupStyle, OutputImageFormat outputFormat
});




}
/// @nodoc
class __$ResizeJobConfigCopyWithImpl<$Res>
    implements _$ResizeJobConfigCopyWith<$Res> {
  __$ResizeJobConfigCopyWithImpl(this._self, this._then);

  final _ResizeJobConfig _self;
  final $Res Function(_ResizeJobConfig) _then;

/// Create a copy of ResizeJobConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sourceFolder = null,Object? outputFolder = null,Object? images = null,Object? targets = null,Object? fitMode = null,Object? mockupStyle = null,Object? outputFormat = null,}) {
  return _then(_ResizeJobConfig(
sourceFolder: null == sourceFolder ? _self.sourceFolder : sourceFolder // ignore: cast_nullable_to_non_nullable
as String,outputFolder: null == outputFolder ? _self.outputFolder : outputFolder // ignore: cast_nullable_to_non_nullable
as String,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<ImageAsset>,targets: null == targets ? _self._targets : targets // ignore: cast_nullable_to_non_nullable
as List<DevicePreset>,fitMode: null == fitMode ? _self.fitMode : fitMode // ignore: cast_nullable_to_non_nullable
as ResizeFit,mockupStyle: null == mockupStyle ? _self.mockupStyle : mockupStyle // ignore: cast_nullable_to_non_nullable
as MockupStyle,outputFormat: null == outputFormat ? _self.outputFormat : outputFormat // ignore: cast_nullable_to_non_nullable
as OutputImageFormat,
  ));
}


}

// dart format on
