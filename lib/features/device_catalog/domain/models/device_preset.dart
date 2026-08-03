import 'package:freezed_annotation/freezed_annotation.dart';

import '../enums/device_orientation.dart';
import '../enums/device_type.dart';

part 'device_preset.freezed.dart';

/// A single target resolution that screenshots can be rendered for, e.g.
/// "iPhone 6.7\" Portrait, 1284×2778".
@freezed
abstract class DevicePreset with _$DevicePreset {
  const factory DevicePreset({
    required String id,
    required DeviceType type,
    required DeviceOrientation orientation,
    required String sizeLabel,
    required int width,
    required int height,
    required String knownDevices,
  }) = _DevicePreset;

  const DevicePreset._();

  String get displayName => '${type.label} $sizeLabel · ${orientation.label}';

  String get resolutionLabel => '$width × $height';
}
