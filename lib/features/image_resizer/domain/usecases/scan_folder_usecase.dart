import '../../../../core/error/failures.dart';
import '../models/image_asset.dart';
import '../repositories/file_system_repository.dart';

/// Validates a folder path and returns the screenshots inside it.
class ScanFolderUseCase {
  final FileSystemRepository _fileSystemRepository;

  const ScanFolderUseCase(this._fileSystemRepository);

  /// Throws an [AppFailure] when the folder is missing or has no images.
  List<ImageAsset> call(String folderPath) {
    if (!_fileSystemRepository.directoryExists(folderPath)) {
      throw FolderNotFoundFailure(folderPath);
    }

    final images = _fileSystemRepository.listImages(folderPath);
    if (images.isEmpty) {
      throw NoImagesFoundFailure(folderPath);
    }

    return images;
  }
}
