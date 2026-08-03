import '../../../../core/presentation/store.dart';
import '../../domain/enums/menu_action.dart';
import '../../domain/repositories/version_check_repository.dart';
import 'app_shell_state.dart';
import 'update_check_status.dart';

/// Drives the main menu: focus navigation plus the optional update check.
class AppShellStore extends Store<AppShellState> {
  final VersionCheckRepository _versionCheckRepository;

  AppShellStore(this._versionCheckRepository) : super(AppShellState.initial());

  MenuAction get focusedAction => MenuAction.values[state.focusedIndex];

  Future<void> checkForUpdates({required String currentVersion}) async {
    emit(
      state.copyWith(
        updateCheckStatus: UpdateCheckStatus.checking,
        updateError: null,
      ),
    );
    try {
      final info = await _versionCheckRepository.checkNoctermVersion(
        currentVersion: currentVersion,
      );
      emit(
        state.copyWith(
          updateCheckStatus: UpdateCheckStatus.success,
          updateInfo: info,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          updateCheckStatus: UpdateCheckStatus.failure,
          updateError: e.toString(),
        ),
      );
    }
  }

  void moveFocus(int delta) {
    final count = MenuAction.values.length;
    final next = (state.focusedIndex + delta) % count;
    emit(state.copyWith(focusedIndex: next < 0 ? next + count : next));
  }
}
