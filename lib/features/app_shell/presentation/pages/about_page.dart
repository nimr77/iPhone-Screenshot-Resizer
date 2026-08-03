import 'package:nocterm/nocterm.dart';

import '../../../../core/theme/app_theme.dart';
import 'main_menu_page.dart' show noctermPinnedVersion;

/// Static "about" screen with version/project information.
class AboutPage extends StatelessComponent {
  const AboutPage({super.key});

  @override
  Component build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('About', style: AppTheme.title),
          const SizedBox(height: 1),
          const Text(
            'Screenshot Resizer',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const Text(
            'A fast, interactive terminal UI for resizing App Store / Play Store',
          ),
          const Text(
            'screenshots to dozens of iPhone, iPad, Mac, Android, Watch & TV resolutions.',
          ),
          const SizedBox(height: 1),
          const Text('Built with:', style: AppTheme.subtitle),
          Text(
            '  nocterm $noctermPinnedVersion  ·  Dart terminal UI framework',
          ),
          const Text('  image             ·  bitmap decode/resize/draw'),
          const Text('  freezed           ·  immutable models & state'),
          const Text('  get_it            ·  dependency injection'),
          const Text('  dio               ·  pub.dev update checks'),
          const SizedBox(height: 1),
          const Text(
            'Architecture: Domain-Driven Design, one folder per feature',
            style: AppTheme.subtitle,
          ),
          const Spacer(),
          const Text('Esc Back', style: AppTheme.hint),
        ],
      ),
    );
  }
}
