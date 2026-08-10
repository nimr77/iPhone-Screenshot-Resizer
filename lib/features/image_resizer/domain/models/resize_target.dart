import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../device_catalog/domain/models/device_preset.dart';
import '../enums/mockup_style.dart';
import '../enums/resize_fit.dart';

part 'resize_target.freezed.dart';

/// A single device preset paired with the fit mode & mockup style it should
/// be rendered with, resolved from either the single shared config or a
/// per-device config.
@freezed
abstract class ResizeTarget with _$ResizeTarget {
  const factory ResizeTarget({
    required DevicePreset preset,
    required ResizeFit fitMode,
    required MockupStyle mockupStyle,
  }) = _ResizeTarget;

  const ResizeTarget._();
}
