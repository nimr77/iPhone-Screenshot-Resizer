import '../../../device_catalog/domain/models/device_preset.dart';
import '../enums/mockup_style.dart';
import '../enums/output_image_format.dart';
import '../enums/resize_fit.dart';
import '../models/image_asset.dart';
import '../models/resize_outcome.dart';

/// Abstraction over the actual pixel-pushing engine (backed by the `image`
/// package in infrastructure). The domain layer only knows about the shape
/// of the request and result.
abstract class ImageRepository {
  Future<ResizeOutcome> resize({
    required ImageAsset source,
    required DevicePreset target,
    required ResizeFit fitMode,
    required MockupStyle mockupStyle,
    required OutputImageFormat outputFormat,
    required String outputFolder,
  });
}
