import 'dart:io';

import 'package:nocterm/nocterm.dart';

import '../../../../core/di/injector.dart';
import '../../../device_catalog/presentation/pages/device_catalog_page.dart';
import '../../../image_resizer/presentation/pages/wizard_page.dart';
import '../../domain/enums/menu_action.dart';
import '../state/app_shell_store.dart';
import '../state/update_check_status.dart';
import '../widgets/logo_banner.dart';
import '../widgets/menu_list.dart';
import 'about_page.dart';
import 'help_page.dart';

/// The pinned `nocterm` version from pubspec.yaml, used for the "check for
/// updates" menu action.
const noctermPinnedVersion = '0.8.0';

/// The very first screen shown when the app launches.
class MainMenuPage extends StatefulComponent {
  const MainMenuPage({super.key});

  @override
  State<MainMenuPage> createState() => _MainMenuPageState();
}

class _MainMenuPageState extends State<MainMenuPage> {
  late final AppShellStore _store;

  @override
  Component build(BuildContext context) {
    return Focusable(
      focused: true,
      onKeyEvent: _handleKey,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const LogoBanner(),
            const SizedBox(height: 1),
            MenuList(focusedIndex: _store.state.focusedIndex),
            const SizedBox(height: 1),
            _buildUpdateStatus(),
            const Spacer(),
            const Text(
              '↑↓ Move   ·   Enter Select   ·   Esc/Q Quit',
              style: TextStyle(color: Colors.gray),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _store.removeListener(_onStoreChanged);
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _store = getIt<AppShellStore>();
    _store.addListener(_onStoreChanged);
  }

  Component _buildUpdateStatus() {
    final state = _store.state;
    return switch (state.updateCheckStatus) {
      UpdateCheckStatus.idle => const SizedBox(),
      UpdateCheckStatus.checking => const Text(
        'Checking pub.dev for nocterm updates...',
        style: TextStyle(color: Colors.gray),
      ),
      UpdateCheckStatus.success => Text(
        state.updateInfo!.isUpToDate
            ? 'nocterm ${state.updateInfo!.currentVersion} is up to date.'
            : 'nocterm update available: ${state.updateInfo!.currentVersion} → ${state.updateInfo!.latestVersion}',
        style: TextStyle(
          color: state.updateInfo!.isUpToDate ? Colors.green : Colors.yellow,
          fontWeight: FontWeight.bold,
        ),
      ),
      UpdateCheckStatus.failure => Text(
        'Update check failed: ${state.updateError}',
        style: const TextStyle(color: Colors.red),
      ),
    };
  }

  bool _handleKey(KeyboardEvent event) {
    if (event.logicalKey == LogicalKey.arrowUp) {
      _store.moveFocus(-1);
      return true;
    }
    if (event.logicalKey == LogicalKey.arrowDown) {
      _store.moveFocus(1);
      return true;
    }
    if (event.logicalKey == LogicalKey.enter) {
      _runAction(_store.focusedAction);
      return true;
    }
    return false;
  }

  void _onStoreChanged() => setState(() {});

  void _runAction(MenuAction action) {
    switch (action) {
      case MenuAction.startWizard:
        Navigator.of(context).pushComponent(const WizardPage());
      case MenuAction.viewDeviceCatalog:
        Navigator.of(context).pushComponent(const DeviceCatalogPage());
      case MenuAction.help:
        Navigator.of(context).pushComponent(const HelpPage());
      case MenuAction.about:
        Navigator.of(context).pushComponent(const AboutPage());
      case MenuAction.checkForUpdates:
        _store.checkForUpdates(currentVersion: noctermPinnedVersion);
      case MenuAction.quit:
        exit(0);
    }
  }
}
