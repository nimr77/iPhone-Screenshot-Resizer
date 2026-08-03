// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'resize_outcome.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ResizeOutcome {

 String get sourceFileName; DevicePreset get target; bool get success; String? get outputPath; String? get errorMessage;
/// Create a copy of ResizeOutcome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResizeOutcomeCopyWith<ResizeOutcome> get copyWith => _$ResizeOutcomeCopyWithImpl<ResizeOutcome>(this as ResizeOutcome, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResizeOutcome&&(identical(other.sourceFileName, sourceFileName) || other.sourceFileName == sourceFileName)&&(identical(other.target, target) || other.target == target)&&(identical(other.success, success) || other.success == success)&&(identical(other.outputPath, outputPath) || other.outputPath == outputPath)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,sourceFileName,target,success,outputPath,errorMessage);

@override
String toString() {
  return 'ResizeOutcome(sourceFileName: $sourceFileName, target: $target, success: $success, outputPath: $outputPath, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $ResizeOutcomeCopyWith<$Res>  {
  factory $ResizeOutcomeCopyWith(ResizeOutcome value, $Res Function(ResizeOutcome) _then) = _$ResizeOutcomeCopyWithImpl;
@useResult
$Res call({
 String sourceFileName, DevicePreset target, bool success, String? outputPath, String? errorMessage
});


$DevicePresetCopyWith<$Res> get target;

}
/// @nodoc
class _$ResizeOutcomeCopyWithImpl<$Res>
    implements $ResizeOutcomeCopyWith<$Res> {
  _$ResizeOutcomeCopyWithImpl(this._self, this._then);

  final ResizeOutcome _self;
  final $Res Function(ResizeOutcome) _then;

/// Create a copy of ResizeOutcome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sourceFileName = null,Object? target = null,Object? success = null,Object? outputPath = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
sourceFileName: null == sourceFileName ? _self.sourceFileName : sourceFileName // ignore: cast_nullable_to_non_nullable
as String,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as DevicePreset,success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,outputPath: freezed == outputPath ? _self.outputPath : outputPath // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ResizeOutcome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DevicePresetCopyWith<$Res> get target {
  
  return $DevicePresetCopyWith<$Res>(_self.target, (value) {
    return _then(_self.copyWith(target: value));
  });
}
}


/// Adds pattern-matching-related methods to [ResizeOutcome].
extension ResizeOutcomePatterns on ResizeOutcome {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResizeOutcome value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResizeOutcome() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResizeOutcome value)  $default,){
final _that = this;
switch (_that) {
case _ResizeOutcome():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResizeOutcome value)?  $default,){
final _that = this;
switch (_that) {
case _ResizeOutcome() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sourceFileName,  DevicePreset target,  bool success,  String? outputPath,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResizeOutcome() when $default != null:
return $default(_that.sourceFileName,_that.target,_that.success,_that.outputPath,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sourceFileName,  DevicePreset target,  bool success,  String? outputPath,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _ResizeOutcome():
return $default(_that.sourceFileName,_that.target,_that.success,_that.outputPath,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sourceFileName,  DevicePreset target,  bool success,  String? outputPath,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ResizeOutcome() when $default != null:
return $default(_that.sourceFileName,_that.target,_that.success,_that.outputPath,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ResizeOutcome extends ResizeOutcome {
  const _ResizeOutcome({required this.sourceFileName, required this.target, required this.success, this.outputPath, this.errorMessage}): super._();
  

@override final  String sourceFileName;
@override final  DevicePreset target;
@override final  bool success;
@override final  String? outputPath;
@override final  String? errorMessage;

/// Create a copy of ResizeOutcome
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResizeOutcomeCopyWith<_ResizeOutcome> get copyWith => __$ResizeOutcomeCopyWithImpl<_ResizeOutcome>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResizeOutcome&&(identical(other.sourceFileName, sourceFileName) || other.sourceFileName == sourceFileName)&&(identical(other.target, target) || other.target == target)&&(identical(other.success, success) || other.success == success)&&(identical(other.outputPath, outputPath) || other.outputPath == outputPath)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,sourceFileName,target,success,outputPath,errorMessage);

@override
String toString() {
  return 'ResizeOutcome(sourceFileName: $sourceFileName, target: $target, success: $success, outputPath: $outputPath, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ResizeOutcomeCopyWith<$Res> implements $ResizeOutcomeCopyWith<$Res> {
  factory _$ResizeOutcomeCopyWith(_ResizeOutcome value, $Res Function(_ResizeOutcome) _then) = __$ResizeOutcomeCopyWithImpl;
@override @useResult
$Res call({
 String sourceFileName, DevicePreset target, bool success, String? outputPath, String? errorMessage
});


@override $DevicePresetCopyWith<$Res> get target;

}
/// @nodoc
class __$ResizeOutcomeCopyWithImpl<$Res>
    implements _$ResizeOutcomeCopyWith<$Res> {
  __$ResizeOutcomeCopyWithImpl(this._self, this._then);

  final _ResizeOutcome _self;
  final $Res Function(_ResizeOutcome) _then;

/// Create a copy of ResizeOutcome
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sourceFileName = null,Object? target = null,Object? success = null,Object? outputPath = freezed,Object? errorMessage = freezed,}) {
  return _then(_ResizeOutcome(
sourceFileName: null == sourceFileName ? _self.sourceFileName : sourceFileName // ignore: cast_nullable_to_non_nullable
as String,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as DevicePreset,success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,outputPath: freezed == outputPath ? _self.outputPath : outputPath // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ResizeOutcome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DevicePresetCopyWith<$Res> get target {
  
  return $DevicePresetCopyWith<$Res>(_self.target, (value) {
    return _then(_self.copyWith(target: value));
  });
}
}

// dart format on
