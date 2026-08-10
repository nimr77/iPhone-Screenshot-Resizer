import 'package:freezed_annotation/freezed_annotation.dart';

import '../enums/output_image_format.dart';
import 'image_asset.dart';
import 'resize_target.dart';

part 'resize_job_config.freezed.dart';

/// Everything needed to run a batch resize job end to end. Each [targets]
/// entry already carries its own resolved fit mode & mockup style, so a
/// single job can mix a per-device config with a shared one.
@freezed
abstract class ResizeJobConfig with _$ResizeJobConfig {
  const factory ResizeJobConfig({
    required String sourceFolder,
    required String outputFolder,
    required List<ImageAsset> images,
    required List<ResizeTarget> targets,
    required OutputImageFormat outputFormat,
  }) = _ResizeJobConfig;

  const ResizeJobConfig._();

  int get totalOperations => images.length * targets.length;
}
