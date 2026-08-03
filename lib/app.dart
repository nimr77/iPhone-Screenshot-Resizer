import 'package:nocterm/nocterm.dart';

import 'core/theme/app_theme.dart';
import 'features/app_shell/presentation/pages/main_menu_page.dart';

/// Root component of the Screenshot Resizer terminal application.
class ScreenshotResizerApp extends StatelessComponent {
  const ScreenshotResizerApp({super.key});

  @override
  Component build(BuildContext context) {
    return const TuiTheme(
      data: AppTheme.data,
      child: Navigator(home: MainMenuPage()),
    );
  }
}
