import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_info.freezed.dart';

/// Result of comparing the pinned `nocterm` dependency against the latest
/// version published on pub.dev.
@freezed
abstract class UpdateInfo with _$UpdateInfo {
  const factory UpdateInfo({
    required String currentVersion,
    required String latestVersion,
  }) = _UpdateInfo;

  const UpdateInfo._();

  bool get isUpToDate => currentVersion == latestVersion;
}
