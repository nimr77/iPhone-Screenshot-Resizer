import 'package:freezed_annotation/freezed_annotation.dart';

import 'resize_outcome.dart';

part 'resize_progress.freezed.dart';

/// A live snapshot of an in-flight resize job, emitted by
/// `ResizeImagesUseCase` while it processes every image/target pair.
@freezed
abstract class ResizeProgress with _$ResizeProgress {
  const factory ResizeProgress({
    required int completed,
    required int total,
    required String currentLabel,
    required List<ResizeOutcome> outcomes,
  }) = _ResizeProgress;

  const ResizeProgress._();

  int get failureCount => outcomes.where((o) => !o.success).length;

  double get fraction => total == 0 ? 0 : completed / total;

  bool get isDone => completed >= total;

  int get successCount => outcomes.where((o) => o.success).length;
}
