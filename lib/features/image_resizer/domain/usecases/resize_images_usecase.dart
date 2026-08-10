import '../models/resize_job_config.dart';
import '../models/resize_outcome.dart';
import '../models/resize_progress.dart';
import '../repositories/file_system_repository.dart';
import '../repositories/image_repository.dart';

/// Runs a full resize job, yielding a [ResizeProgress] snapshot after every
/// single image/target pair so the UI can show a live progress bar.
class ResizeImagesUseCase {
  final ImageRepository _imageRepository;

  final FileSystemRepository _fileSystemRepository;
  const ResizeImagesUseCase(this._imageRepository, this._fileSystemRepository);

  Stream<ResizeProgress> call(ResizeJobConfig config) async* {
    _fileSystemRepository.ensureDirectory(config.outputFolder);

    final outcomes = <ResizeOutcome>[];
    final total = config.totalOperations;
    var completed = 0;

    for (final target in config.targets) {
      // Group exported files by device type, e.g. `<output>/iphone/`.
      final deviceFolder = _fileSystemRepository.joinPath([
        config.outputFolder,
        target.preset.type.folderSlug,
      ]);
      _fileSystemRepository.ensureDirectory(deviceFolder);

      for (final image in config.images) {
        final outcome = await _imageRepository.resize(
          source: image,
          target: target.preset,
          fitMode: target.fitMode,
          mockupStyle: target.mockupStyle,
          outputFormat: config.outputFormat,
          outputFolder: deviceFolder,
        );

        outcomes.add(outcome);
        completed++;

        yield ResizeProgress(
          completed: completed,
          total: total,
          currentLabel: '${image.fileName} → ${target.preset.displayName}',
          outcomes: List.unmodifiable(outcomes),
        );
      }
    }
  }
}
