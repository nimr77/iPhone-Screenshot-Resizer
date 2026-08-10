// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wizard_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WizardState {

 WizardStep get step; String get folderPath; String get outputFolder; String? get folderError; List<ImageAsset> get images; Set<DeviceType> get selectedDeviceTypes; Set<String> get selectedPresetIds; List<DevicePreset> get availablePresets; int get resolutionDeviceIndex; ResizeFit get fitMode; MockupStyle get mockupStyle; OutputImageFormat get outputFormat; ConfigMode get configMode; Map<DeviceType, ResizeFit> get perDeviceFitMode; Map<DeviceType, MockupStyle> get perDeviceMockupStyle; int get configDeviceIndex; ResizeProgress? get progress; String? get errorMessage; int get focusedIndex;
/// Create a copy of WizardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WizardStateCopyWith<WizardState> get copyWith => _$WizardStateCopyWithImpl<WizardState>(this as WizardState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WizardState&&(identical(other.step, step) || other.step == step)&&(identical(other.folderPath, folderPath) || other.folderPath == folderPath)&&(identical(other.outputFolder, outputFolder) || other.outputFolder == outputFolder)&&(identical(other.folderError, folderError) || other.folderError == folderError)&&const DeepCollectionEquality().equals(other.images, images)&&const DeepCollectionEquality().equals(other.selectedDeviceTypes, selectedDeviceTypes)&&const DeepCollectionEquality().equals(other.selectedPresetIds, selectedPresetIds)&&const DeepCollectionEquality().equals(other.availablePresets, availablePresets)&&(identical(other.resolutionDeviceIndex, resolutionDeviceIndex) || other.resolutionDeviceIndex == resolutionDeviceIndex)&&(identical(other.fitMode, fitMode) || other.fitMode == fitMode)&&(identical(other.mockupStyle, mockupStyle) || other.mockupStyle == mockupStyle)&&(identical(other.outputFormat, outputFormat) || other.outputFormat == outputFormat)&&(identical(other.configMode, configMode) || other.configMode == configMode)&&const DeepCollectionEquality().equals(other.perDeviceFitMode, perDeviceFitMode)&&const DeepCollectionEquality().equals(other.perDeviceMockupStyle, perDeviceMockupStyle)&&(identical(other.configDeviceIndex, configDeviceIndex) || other.configDeviceIndex == configDeviceIndex)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.focusedIndex, focusedIndex) || other.focusedIndex == focusedIndex));
}


@override
int get hashCode => Object.hashAll([runtimeType,step,folderPath,outputFolder,folderError,const DeepCollectionEquality().hash(images),const DeepCollectionEquality().hash(selectedDeviceTypes),const DeepCollectionEquality().hash(selectedPresetIds),const DeepCollectionEquality().hash(availablePresets),resolutionDeviceIndex,fitMode,mockupStyle,outputFormat,configMode,const DeepCollectionEquality().hash(perDeviceFitMode),const DeepCollectionEquality().hash(perDeviceMockupStyle),configDeviceIndex,progress,errorMessage,focusedIndex]);

@override
String toString() {
  return 'WizardState(step: $step, folderPath: $folderPath, outputFolder: $outputFolder, folderError: $folderError, images: $images, selectedDeviceTypes: $selectedDeviceTypes, selectedPresetIds: $selectedPresetIds, availablePresets: $availablePresets, resolutionDeviceIndex: $resolutionDeviceIndex, fitMode: $fitMode, mockupStyle: $mockupStyle, outputFormat: $outputFormat, configMode: $configMode, perDeviceFitMode: $perDeviceFitMode, perDeviceMockupStyle: $perDeviceMockupStyle, configDeviceIndex: $configDeviceIndex, progress: $progress, errorMessage: $errorMessage, focusedIndex: $focusedIndex)';
}


}

/// @nodoc
abstract mixin class $WizardStateCopyWith<$Res>  {
  factory $WizardStateCopyWith(WizardState value, $Res Function(WizardState) _then) = _$WizardStateCopyWithImpl;
@useResult
$Res call({
 WizardStep step, String folderPath, String outputFolder, String? folderError, List<ImageAsset> images, Set<DeviceType> selectedDeviceTypes, Set<String> selectedPresetIds, List<DevicePreset> availablePresets, int resolutionDeviceIndex, ResizeFit fitMode, MockupStyle mockupStyle, OutputImageFormat outputFormat, ConfigMode configMode, Map<DeviceType, ResizeFit> perDeviceFitMode, Map<DeviceType, MockupStyle> perDeviceMockupStyle, int configDeviceIndex, ResizeProgress? progress, String? errorMessage, int focusedIndex
});


$ResizeProgressCopyWith<$Res>? get progress;

}
/// @nodoc
class _$WizardStateCopyWithImpl<$Res>
    implements $WizardStateCopyWith<$Res> {
  _$WizardStateCopyWithImpl(this._self, this._then);

  final WizardState _self;
  final $Res Function(WizardState) _then;

/// Create a copy of WizardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,Object? folderPath = null,Object? outputFolder = null,Object? folderError = freezed,Object? images = null,Object? selectedDeviceTypes = null,Object? selectedPresetIds = null,Object? availablePresets = null,Object? resolutionDeviceIndex = null,Object? fitMode = null,Object? mockupStyle = null,Object? outputFormat = null,Object? configMode = null,Object? perDeviceFitMode = null,Object? perDeviceMockupStyle = null,Object? configDeviceIndex = null,Object? progress = freezed,Object? errorMessage = freezed,Object? focusedIndex = null,}) {
  return _then(_self.copyWith(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as WizardStep,folderPath: null == folderPath ? _self.folderPath : folderPath // ignore: cast_nullable_to_non_nullable
as String,outputFolder: null == outputFolder ? _self.outputFolder : outputFolder // ignore: cast_nullable_to_non_nullable
as String,folderError: freezed == folderError ? _self.folderError : folderError // ignore: cast_nullable_to_non_nullable
as String?,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<ImageAsset>,selectedDeviceTypes: null == selectedDeviceTypes ? _self.selectedDeviceTypes : selectedDeviceTypes // ignore: cast_nullable_to_non_nullable
as Set<DeviceType>,selectedPresetIds: null == selectedPresetIds ? _self.selectedPresetIds : selectedPresetIds // ignore: cast_nullable_to_non_nullable
as Set<String>,availablePresets: null == availablePresets ? _self.availablePresets : availablePresets // ignore: cast_nullable_to_non_nullable
as List<DevicePreset>,resolutionDeviceIndex: null == resolutionDeviceIndex ? _self.resolutionDeviceIndex : resolutionDeviceIndex // ignore: cast_nullable_to_non_nullable
as int,fitMode: null == fitMode ? _self.fitMode : fitMode // ignore: cast_nullable_to_non_nullable
as ResizeFit,mockupStyle: null == mockupStyle ? _self.mockupStyle : mockupStyle // ignore: cast_nullable_to_non_nullable
as MockupStyle,outputFormat: null == outputFormat ? _self.outputFormat : outputFormat // ignore: cast_nullable_to_non_nullable
as OutputImageFormat,configMode: null == configMode ? _self.configMode : configMode // ignore: cast_nullable_to_non_nullable
as ConfigMode,perDeviceFitMode: null == perDeviceFitMode ? _self.perDeviceFitMode : perDeviceFitMode // ignore: cast_nullable_to_non_nullable
as Map<DeviceType, ResizeFit>,perDeviceMockupStyle: null == perDeviceMockupStyle ? _self.perDeviceMockupStyle : perDeviceMockupStyle // ignore: cast_nullable_to_non_nullable
as Map<DeviceType, MockupStyle>,configDeviceIndex: null == configDeviceIndex ? _self.configDeviceIndex : configDeviceIndex // ignore: cast_nullable_to_non_nullable
as int,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as ResizeProgress?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,focusedIndex: null == focusedIndex ? _self.focusedIndex : focusedIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of WizardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResizeProgressCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $ResizeProgressCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}


/// Adds pattern-matching-related methods to [WizardState].
extension WizardStatePatterns on WizardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WizardState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WizardState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WizardState value)  $default,){
final _that = this;
switch (_that) {
case _WizardState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WizardState value)?  $default,){
final _that = this;
switch (_that) {
case _WizardState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WizardStep step,  String folderPath,  String outputFolder,  String? folderError,  List<ImageAsset> images,  Set<DeviceType> selectedDeviceTypes,  Set<String> selectedPresetIds,  List<DevicePreset> availablePresets,  int resolutionDeviceIndex,  ResizeFit fitMode,  MockupStyle mockupStyle,  OutputImageFormat outputFormat,  ConfigMode configMode,  Map<DeviceType, ResizeFit> perDeviceFitMode,  Map<DeviceType, MockupStyle> perDeviceMockupStyle,  int configDeviceIndex,  ResizeProgress? progress,  String? errorMessage,  int focusedIndex)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WizardState() when $default != null:
return $default(_that.step,_that.folderPath,_that.outputFolder,_that.folderError,_that.images,_that.selectedDeviceTypes,_that.selectedPresetIds,_that.availablePresets,_that.resolutionDeviceIndex,_that.fitMode,_that.mockupStyle,_that.outputFormat,_that.configMode,_that.perDeviceFitMode,_that.perDeviceMockupStyle,_that.configDeviceIndex,_that.progress,_that.errorMessage,_that.focusedIndex);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WizardStep step,  String folderPath,  String outputFolder,  String? folderError,  List<ImageAsset> images,  Set<DeviceType> selectedDeviceTypes,  Set<String> selectedPresetIds,  List<DevicePreset> availablePresets,  int resolutionDeviceIndex,  ResizeFit fitMode,  MockupStyle mockupStyle,  OutputImageFormat outputFormat,  ConfigMode configMode,  Map<DeviceType, ResizeFit> perDeviceFitMode,  Map<DeviceType, MockupStyle> perDeviceMockupStyle,  int configDeviceIndex,  ResizeProgress? progress,  String? errorMessage,  int focusedIndex)  $default,) {final _that = this;
switch (_that) {
case _WizardState():
return $default(_that.step,_that.folderPath,_that.outputFolder,_that.folderError,_that.images,_that.selectedDeviceTypes,_that.selectedPresetIds,_that.availablePresets,_that.resolutionDeviceIndex,_that.fitMode,_that.mockupStyle,_that.outputFormat,_that.configMode,_that.perDeviceFitMode,_that.perDeviceMockupStyle,_that.configDeviceIndex,_that.progress,_that.errorMessage,_that.focusedIndex);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WizardStep step,  String folderPath,  String outputFolder,  String? folderError,  List<ImageAsset> images,  Set<DeviceType> selectedDeviceTypes,  Set<String> selectedPresetIds,  List<DevicePreset> availablePresets,  int resolutionDeviceIndex,  ResizeFit fitMode,  MockupStyle mockupStyle,  OutputImageFormat outputFormat,  ConfigMode configMode,  Map<DeviceType, ResizeFit> perDeviceFitMode,  Map<DeviceType, MockupStyle> perDeviceMockupStyle,  int configDeviceIndex,  ResizeProgress? progress,  String? errorMessage,  int focusedIndex)?  $default,) {final _that = this;
switch (_that) {
case _WizardState() when $default != null:
return $default(_that.step,_that.folderPath,_that.outputFolder,_that.folderError,_that.images,_that.selectedDeviceTypes,_that.selectedPresetIds,_that.availablePresets,_that.resolutionDeviceIndex,_that.fitMode,_that.mockupStyle,_that.outputFormat,_that.configMode,_that.perDeviceFitMode,_that.perDeviceMockupStyle,_that.configDeviceIndex,_that.progress,_that.errorMessage,_that.focusedIndex);case _:
  return null;

}
}

}

/// @nodoc


class _WizardState extends WizardState {
  const _WizardState({required this.step, required this.folderPath, required this.outputFolder, this.folderError, required final  List<ImageAsset> images, required final  Set<DeviceType> selectedDeviceTypes, required final  Set<String> selectedPresetIds, required final  List<DevicePreset> availablePresets, required this.resolutionDeviceIndex, required this.fitMode, required this.mockupStyle, required this.outputFormat, required this.configMode, required final  Map<DeviceType, ResizeFit> perDeviceFitMode, required final  Map<DeviceType, MockupStyle> perDeviceMockupStyle, required this.configDeviceIndex, this.progress, this.errorMessage, required this.focusedIndex}): _images = images,_selectedDeviceTypes = selectedDeviceTypes,_selectedPresetIds = selectedPresetIds,_availablePresets = availablePresets,_perDeviceFitMode = perDeviceFitMode,_perDeviceMockupStyle = perDeviceMockupStyle,super._();
  

@override final  WizardStep step;
@override final  String folderPath;
@override final  String outputFolder;
@override final  String? folderError;
 final  List<ImageAsset> _images;
@override List<ImageAsset> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}

 final  Set<DeviceType> _selectedDeviceTypes;
@override Set<DeviceType> get selectedDeviceTypes {
  if (_selectedDeviceTypes is EqualUnmodifiableSetView) return _selectedDeviceTypes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_selectedDeviceTypes);
}

 final  Set<String> _selectedPresetIds;
@override Set<String> get selectedPresetIds {
  if (_selectedPresetIds is EqualUnmodifiableSetView) return _selectedPresetIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_selectedPresetIds);
}

 final  List<DevicePreset> _availablePresets;
@override List<DevicePreset> get availablePresets {
  if (_availablePresets is EqualUnmodifiableListView) return _availablePresets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_availablePresets);
}

@override final  int resolutionDeviceIndex;
@override final  ResizeFit fitMode;
@override final  MockupStyle mockupStyle;
@override final  OutputImageFormat outputFormat;
@override final  ConfigMode configMode;
 final  Map<DeviceType, ResizeFit> _perDeviceFitMode;
@override Map<DeviceType, ResizeFit> get perDeviceFitMode {
  if (_perDeviceFitMode is EqualUnmodifiableMapView) return _perDeviceFitMode;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_perDeviceFitMode);
}

 final  Map<DeviceType, MockupStyle> _perDeviceMockupStyle;
@override Map<DeviceType, MockupStyle> get perDeviceMockupStyle {
  if (_perDeviceMockupStyle is EqualUnmodifiableMapView) return _perDeviceMockupStyle;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_perDeviceMockupStyle);
}

@override final  int configDeviceIndex;
@override final  ResizeProgress? progress;
@override final  String? errorMessage;
@override final  int focusedIndex;

/// Create a copy of WizardState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WizardStateCopyWith<_WizardState> get copyWith => __$WizardStateCopyWithImpl<_WizardState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WizardState&&(identical(other.step, step) || other.step == step)&&(identical(other.folderPath, folderPath) || other.folderPath == folderPath)&&(identical(other.outputFolder, outputFolder) || other.outputFolder == outputFolder)&&(identical(other.folderError, folderError) || other.folderError == folderError)&&const DeepCollectionEquality().equals(other._images, _images)&&const DeepCollectionEquality().equals(other._selectedDeviceTypes, _selectedDeviceTypes)&&const DeepCollectionEquality().equals(other._selectedPresetIds, _selectedPresetIds)&&const DeepCollectionEquality().equals(other._availablePresets, _availablePresets)&&(identical(other.resolutionDeviceIndex, resolutionDeviceIndex) || other.resolutionDeviceIndex == resolutionDeviceIndex)&&(identical(other.fitMode, fitMode) || other.fitMode == fitMode)&&(identical(other.mockupStyle, mockupStyle) || other.mockupStyle == mockupStyle)&&(identical(other.outputFormat, outputFormat) || other.outputFormat == outputFormat)&&(identical(other.configMode, configMode) || other.configMode == configMode)&&const DeepCollectionEquality().equals(other._perDeviceFitMode, _perDeviceFitMode)&&const DeepCollectionEquality().equals(other._perDeviceMockupStyle, _perDeviceMockupStyle)&&(identical(other.configDeviceIndex, configDeviceIndex) || other.configDeviceIndex == configDeviceIndex)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.focusedIndex, focusedIndex) || other.focusedIndex == focusedIndex));
}


@override
int get hashCode => Object.hashAll([runtimeType,step,folderPath,outputFolder,folderError,const DeepCollectionEquality().hash(_images),const DeepCollectionEquality().hash(_selectedDeviceTypes),const DeepCollectionEquality().hash(_selectedPresetIds),const DeepCollectionEquality().hash(_availablePresets),resolutionDeviceIndex,fitMode,mockupStyle,outputFormat,configMode,const DeepCollectionEquality().hash(_perDeviceFitMode),const DeepCollectionEquality().hash(_perDeviceMockupStyle),configDeviceIndex,progress,errorMessage,focusedIndex]);

@override
String toString() {
  return 'WizardState(step: $step, folderPath: $folderPath, outputFolder: $outputFolder, folderError: $folderError, images: $images, selectedDeviceTypes: $selectedDeviceTypes, selectedPresetIds: $selectedPresetIds, availablePresets: $availablePresets, resolutionDeviceIndex: $resolutionDeviceIndex, fitMode: $fitMode, mockupStyle: $mockupStyle, outputFormat: $outputFormat, configMode: $configMode, perDeviceFitMode: $perDeviceFitMode, perDeviceMockupStyle: $perDeviceMockupStyle, configDeviceIndex: $configDeviceIndex, progress: $progress, errorMessage: $errorMessage, focusedIndex: $focusedIndex)';
}


}

/// @nodoc
abstract mixin class _$WizardStateCopyWith<$Res> implements $WizardStateCopyWith<$Res> {
  factory _$WizardStateCopyWith(_WizardState value, $Res Function(_WizardState) _then) = __$WizardStateCopyWithImpl;
@override @useResult
$Res call({
 WizardStep step, String folderPath, String outputFolder, String? folderError, List<ImageAsset> images, Set<DeviceType> selectedDeviceTypes, Set<String> selectedPresetIds, List<DevicePreset> availablePresets, int resolutionDeviceIndex, ResizeFit fitMode, MockupStyle mockupStyle, OutputImageFormat outputFormat, ConfigMode configMode, Map<DeviceType, ResizeFit> perDeviceFitMode, Map<DeviceType, MockupStyle> perDeviceMockupStyle, int configDeviceIndex, ResizeProgress? progress, String? errorMessage, int focusedIndex
});


@override $ResizeProgressCopyWith<$Res>? get progress;

}
/// @nodoc
class __$WizardStateCopyWithImpl<$Res>
    implements _$WizardStateCopyWith<$Res> {
  __$WizardStateCopyWithImpl(this._self, this._then);

  final _WizardState _self;
  final $Res Function(_WizardState) _then;

/// Create a copy of WizardState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,Object? folderPath = null,Object? outputFolder = null,Object? folderError = freezed,Object? images = null,Object? selectedDeviceTypes = null,Object? selectedPresetIds = null,Object? availablePresets = null,Object? resolutionDeviceIndex = null,Object? fitMode = null,Object? mockupStyle = null,Object? outputFormat = null,Object? configMode = null,Object? perDeviceFitMode = null,Object? perDeviceMockupStyle = null,Object? configDeviceIndex = null,Object? progress = freezed,Object? errorMessage = freezed,Object? focusedIndex = null,}) {
  return _then(_WizardState(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as WizardStep,folderPath: null == folderPath ? _self.folderPath : folderPath // ignore: cast_nullable_to_non_nullable
as String,outputFolder: null == outputFolder ? _self.outputFolder : outputFolder // ignore: cast_nullable_to_non_nullable
as String,folderError: freezed == folderError ? _self.folderError : folderError // ignore: cast_nullable_to_non_nullable
as String?,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<ImageAsset>,selectedDeviceTypes: null == selectedDeviceTypes ? _self._selectedDeviceTypes : selectedDeviceTypes // ignore: cast_nullable_to_non_nullable
as Set<DeviceType>,selectedPresetIds: null == selectedPresetIds ? _self._selectedPresetIds : selectedPresetIds // ignore: cast_nullable_to_non_nullable
as Set<String>,availablePresets: null == availablePresets ? _self._availablePresets : availablePresets // ignore: cast_nullable_to_non_nullable
as List<DevicePreset>,resolutionDeviceIndex: null == resolutionDeviceIndex ? _self.resolutionDeviceIndex : resolutionDeviceIndex // ignore: cast_nullable_to_non_nullable
as int,fitMode: null == fitMode ? _self.fitMode : fitMode // ignore: cast_nullable_to_non_nullable
as ResizeFit,mockupStyle: null == mockupStyle ? _self.mockupStyle : mockupStyle // ignore: cast_nullable_to_non_nullable
as MockupStyle,outputFormat: null == outputFormat ? _self.outputFormat : outputFormat // ignore: cast_nullable_to_non_nullable
as OutputImageFormat,configMode: null == configMode ? _self.configMode : configMode // ignore: cast_nullable_to_non_nullable
as ConfigMode,perDeviceFitMode: null == perDeviceFitMode ? _self._perDeviceFitMode : perDeviceFitMode // ignore: cast_nullable_to_non_nullable
as Map<DeviceType, ResizeFit>,perDeviceMockupStyle: null == perDeviceMockupStyle ? _self._perDeviceMockupStyle : perDeviceMockupStyle // ignore: cast_nullable_to_non_nullable
as Map<DeviceType, MockupStyle>,configDeviceIndex: null == configDeviceIndex ? _self.configDeviceIndex : configDeviceIndex // ignore: cast_nullable_to_non_nullable
as int,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as ResizeProgress?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,focusedIndex: null == focusedIndex ? _self.focusedIndex : focusedIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of WizardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResizeProgressCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $ResizeProgressCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}

// dart format on
