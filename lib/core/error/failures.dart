/// Domain-level failures surfaced to the presentation layer.
///
/// Kept as plain sealed classes (no freezed) since they are simple,
/// message-carrying value types with no need for copyWith/serialization.
sealed class AppFailure {
  final String message;

  const AppFailure(this.message);

  @override
  String toString() => message;
}

final class FolderNotFoundFailure extends AppFailure {
  const FolderNotFoundFailure(String path) : super('Folder not found: $path');
}

final class NoDeviceTypeSelectedFailure extends AppFailure {
  const NoDeviceTypeSelectedFailure()
    : super('Select at least one device category to continue.');
}

final class NoImagesFoundFailure extends AppFailure {
  const NoImagesFoundFailure(String path)
    : super('No PNG/JPG screenshots found in: $path');
}

final class NoResolutionSelectedFailure extends AppFailure {
  const NoResolutionSelectedFailure()
    : super('Select at least one target resolution to continue.');
}

final class OutputWriteFailure extends AppFailure {
  const OutputWriteFailure(String reason)
    : super('Could not write output: $reason');
}
