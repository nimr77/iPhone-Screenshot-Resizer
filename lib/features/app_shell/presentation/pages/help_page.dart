import 'package:nocterm/nocterm.dart';

import '../../../../core/theme/app_theme.dart';

/// Static help screen with keyboard shortcuts and usage tips.
class HelpPage extends StatelessComponent {
  const HelpPage({super.key});

  @override
  Component build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Help', style: AppTheme.title),
          const SizedBox(height: 1),
          const Text('General', style: AppTheme.subtitle),
          const Text('  ↑ / ↓        Move selection'),
          const Text('  Enter        Confirm / next step'),
          const Text('  Space        Toggle a checkbox item'),
          const Text('  Esc          Go back / cancel'),
          const SizedBox(height: 1),
          const Text('Resize wizard', style: AppTheme.subtitle),
          const Text('  1. Enter the folder containing your raw screenshots.'),
          const Text('  2. Choose which device categories to target.'),
          const Text('  3. Pick the exact resolutions you need.'),
          const Text('  4. Choose contain (fit) or cover (fill) scaling.'),
          const Text(
            '  5. Pick a mockup style: plain, framed, shadow or gradient.',
          ),
          const Text('  6. Review and confirm to generate every file.'),
          const SizedBox(height: 1),
          const Text('Output', style: AppTheme.subtitle),
          const Text(
            '  Resized screenshots are written to a `resized_screenshots`',
          ),
          const Text('  subfolder next to your source images, one file per'),
          const Text('  screenshot × resolution combination.'),
          const Spacer(),
          const Text('Esc Back', style: AppTheme.hint),
        ],
      ),
    );
  }
}
