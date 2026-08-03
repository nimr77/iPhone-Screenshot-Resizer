import '../models/image_asset.dart';

/// Abstraction over the OS filesystem so the domain layer never touches
/// `dart:io` directly.
abstract class FileSystemRepository {
  /// Builds the conventional `<folder>/resized_screenshots` output path.
  String buildOutputFolder(String sourceFolder);

  bool directoryExists(String path);

  /// Creates [path] (and parents) if it doesn't exist yet.
  void ensureDirectory(String path);

  String joinPath(List<String> parts);

  /// Lists supported screenshots (`.png`, `.jpg`, `.jpeg`) inside [folderPath].
  List<ImageAsset> listImages(String folderPath);
}
