import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/models/update_info.dart';
import 'update_check_status.dart';

part 'app_shell_state.freezed.dart';

/// UI state for the main menu shell.
@freezed
abstract class AppShellState with _$AppShellState {
  const factory AppShellState({
    required int focusedIndex,
    required UpdateCheckStatus updateCheckStatus,
    UpdateInfo? updateInfo,
    String? updateError,
  }) = _AppShellState;

  factory AppShellState.initial() => const AppShellState(
    focusedIndex: 0,
    updateCheckStatus: UpdateCheckStatus.idle,
  );

  const AppShellState._();
}
