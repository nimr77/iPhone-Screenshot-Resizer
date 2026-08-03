// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'resize_progress.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ResizeProgress {

 int get completed; int get total; String get currentLabel; List<ResizeOutcome> get outcomes;
/// Create a copy of ResizeProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResizeProgressCopyWith<ResizeProgress> get copyWith => _$ResizeProgressCopyWithImpl<ResizeProgress>(this as ResizeProgress, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResizeProgress&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.total, total) || other.total == total)&&(identical(other.currentLabel, currentLabel) || other.currentLabel == currentLabel)&&const DeepCollectionEquality().equals(other.outcomes, outcomes));
}


@override
int get hashCode => Object.hash(runtimeType,completed,total,currentLabel,const DeepCollectionEquality().hash(outcomes));

@override
String toString() {
  return 'ResizeProgress(completed: $completed, total: $total, currentLabel: $currentLabel, outcomes: $outcomes)';
}


}

/// @nodoc
abstract mixin class $ResizeProgressCopyWith<$Res>  {
  factory $ResizeProgressCopyWith(ResizeProgress value, $Res Function(ResizeProgress) _then) = _$ResizeProgressCopyWithImpl;
@useResult
$Res call({
 int completed, int total, String currentLabel, List<ResizeOutcome> outcomes
});




}
/// @nodoc
class _$ResizeProgressCopyWithImpl<$Res>
    implements $ResizeProgressCopyWith<$Res> {
  _$ResizeProgressCopyWithImpl(this._self, this._then);

  final ResizeProgress _self;
  final $Res Function(ResizeProgress) _then;

/// Create a copy of ResizeProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? completed = null,Object? total = null,Object? currentLabel = null,Object? outcomes = null,}) {
  return _then(_self.copyWith(
completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,currentLabel: null == currentLabel ? _self.currentLabel : currentLabel // ignore: cast_nullable_to_non_nullable
as String,outcomes: null == outcomes ? _self.outcomes : outcomes // ignore: cast_nullable_to_non_nullable
as List<ResizeOutcome>,
  ));
}

}


/// Adds pattern-matching-related methods to [ResizeProgress].
extension ResizeProgressPatterns on ResizeProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResizeProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResizeProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResizeProgress value)  $default,){
final _that = this;
switch (_that) {
case _ResizeProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResizeProgress value)?  $default,){
final _that = this;
switch (_that) {
case _ResizeProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int completed,  int total,  String currentLabel,  List<ResizeOutcome> outcomes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResizeProgress() when $default != null:
return $default(_that.completed,_that.total,_that.currentLabel,_that.outcomes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int completed,  int total,  String currentLabel,  List<ResizeOutcome> outcomes)  $default,) {final _that = this;
switch (_that) {
case _ResizeProgress():
return $default(_that.completed,_that.total,_that.currentLabel,_that.outcomes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int completed,  int total,  String currentLabel,  List<ResizeOutcome> outcomes)?  $default,) {final _that = this;
switch (_that) {
case _ResizeProgress() when $default != null:
return $default(_that.completed,_that.total,_that.currentLabel,_that.outcomes);case _:
  return null;

}
}

}

/// @nodoc


class _ResizeProgress extends ResizeProgress {
  const _ResizeProgress({required this.completed, required this.total, required this.currentLabel, required final  List<ResizeOutcome> outcomes}): _outcomes = outcomes,super._();
  

@override final  int completed;
@override final  int total;
@override final  String currentLabel;
 final  List<ResizeOutcome> _outcomes;
@override List<ResizeOutcome> get outcomes {
  if (_outcomes is EqualUnmodifiableListView) return _outcomes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_outcomes);
}


/// Create a copy of ResizeProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResizeProgressCopyWith<_ResizeProgress> get copyWith => __$ResizeProgressCopyWithImpl<_ResizeProgress>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResizeProgress&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.total, total) || other.total == total)&&(identical(other.currentLabel, currentLabel) || other.currentLabel == currentLabel)&&const DeepCollectionEquality().equals(other._outcomes, _outcomes));
}


@override
int get hashCode => Object.hash(runtimeType,completed,total,currentLabel,const DeepCollectionEquality().hash(_outcomes));

@override
String toString() {
  return 'ResizeProgress(completed: $completed, total: $total, currentLabel: $currentLabel, outcomes: $outcomes)';
}


}

/// @nodoc
abstract mixin class _$ResizeProgressCopyWith<$Res> implements $ResizeProgressCopyWith<$Res> {
  factory _$ResizeProgressCopyWith(_ResizeProgress value, $Res Function(_ResizeProgress) _then) = __$ResizeProgressCopyWithImpl;
@override @useResult
$Res call({
 int completed, int total, String currentLabel, List<ResizeOutcome> outcomes
});




}
/// @nodoc
class __$ResizeProgressCopyWithImpl<$Res>
    implements _$ResizeProgressCopyWith<$Res> {
  __$ResizeProgressCopyWithImpl(this._self, this._then);

  final _ResizeProgress _self;
  final $Res Function(_ResizeProgress) _then;

/// Create a copy of ResizeProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? completed = null,Object? total = null,Object? currentLabel = null,Object? outcomes = null,}) {
  return _then(_ResizeProgress(
completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,currentLabel: null == currentLabel ? _self.currentLabel : currentLabel // ignore: cast_nullable_to_non_nullable
as String,outcomes: null == outcomes ? _self._outcomes : outcomes // ignore: cast_nullable_to_non_nullable
as List<ResizeOutcome>,
  ));
}


}

// dart format on
