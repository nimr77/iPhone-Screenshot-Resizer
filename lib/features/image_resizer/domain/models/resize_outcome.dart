import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../device_catalog/domain/models/device_preset.dart';

part 'resize_outcome.freezed.dart';

/// The result of resizing a single image for a single [target] preset.
@freezed
abstract class ResizeOutcome with _$ResizeOutcome {
  const factory ResizeOutcome({
    required String sourceFileName,
    required DevicePreset target,
    required bool success,
    String? outputPath,
    String? errorMessage,
  }) = _ResizeOutcome;

  const ResizeOutcome._();
}
