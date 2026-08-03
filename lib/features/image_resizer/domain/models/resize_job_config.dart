import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../device_catalog/domain/models/device_preset.dart';
import '../enums/mockup_style.dart';
import '../enums/output_image_format.dart';
import '../enums/resize_fit.dart';
import 'image_asset.dart';

part 'resize_job_config.freezed.dart';

/// Everything needed to run a batch resize job end to end.
@freezed
abstract class ResizeJobConfig with _$ResizeJobConfig {
  const factory ResizeJobConfig({
    required String sourceFolder,
    required String outputFolder,
    required List<ImageAsset> images,
    required List<DevicePreset> targets,
    required ResizeFit fitMode,
    required MockupStyle mockupStyle,
    required OutputImageFormat outputFormat,
  }) = _ResizeJobConfig;

  const ResizeJobConfig._();

  int get totalOperations => images.length * targets.length;
}
