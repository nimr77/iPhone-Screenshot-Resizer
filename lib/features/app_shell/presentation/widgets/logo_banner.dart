import 'package:nocterm/nocterm.dart';

import '../../../../core/theme/app_theme.dart';

/// Big ASCII-art title shown at the top of the main menu.
class LogoBanner extends StatelessComponent {
  const LogoBanner({super.key});

  @override
  Component build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AsciiText(
          'RESIZER',
          font: AsciiFont.slim,
          style: const TextStyle(
            color: AppTheme.accent,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Text(
          'Screenshot Resizer for App Store & Play Store',
          style: AppTheme.subtitle,
        ),
      ],
    );
  }
}
