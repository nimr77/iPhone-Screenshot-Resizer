import 'package:freezed_annotation/freezed_annotation.dart';

part 'image_asset.freezed.dart';

/// A single screenshot found on disk, ready to be resized.
@freezed
abstract class ImageAsset with _$ImageAsset {
  const factory ImageAsset({
    required String path,
    required String fileName,
    required int fileSizeBytes,
  }) = _ImageAsset;

  const ImageAsset._();
}
