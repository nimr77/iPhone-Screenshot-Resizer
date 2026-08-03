import 'dart:io';

import 'package:path/path.dart' as p;

import '../../domain/models/image_asset.dart';
import '../../domain/repositories/file_system_repository.dart';

const _supportedExtensions = {'.png', '.jpg', '.jpeg'};

/// [FileSystemRepository] backed by `dart:io` and the `path` package.
class IoFileSystemRepository implements FileSystemRepository {
  @override
  String buildOutputFolder(String sourceFolder) =>
      p.join(sourceFolder, 'resized_screenshots');

  @override
  bool directoryExists(String path) => Directory(path).existsSync();

  @override
  void ensureDirectory(String path) =>
      Directory(path).createSync(recursive: true);

  @override
  String joinPath(List<String> parts) => p.joinAll(parts);

  @override
  List<ImageAsset> listImages(String folderPath) {
    final assets = <ImageAsset>[];
    for (final entity in Directory(folderPath).listSync(followLinks: false)) {
      if (entity is! File) continue;
      final extension = p.extension(entity.path).toLowerCase();
      if (!_supportedExtensions.contains(extension)) continue;

      assets.add(
        ImageAsset(
          path: entity.path,
          fileName: p.basename(entity.path),
          fileSizeBytes: entity.lengthSync(),
        ),
      );
    }

    assets.sort((a, b) => a.fileName.compareTo(b.fileName));
    return assets;
  }
}
