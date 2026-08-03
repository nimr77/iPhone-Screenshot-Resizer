import 'package:nocterm/nocterm.dart';

import '../../../../core/theme/app_theme.dart';
import '../state/wizard_state.dart';

/// Step 7: live progress while the resize job runs.
class ProcessingPage extends StatelessComponent {
  final WizardState state;

  const ProcessingPage({super.key, required this.state});

  @override
  Component build(BuildContext context) {
    final progress = state.progress;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text('Resizing screenshots...', style: AppTheme.subtitle),
        const SizedBox(height: 1),
        ProgressBar(
          value: progress?.fraction ?? 0,
          showPercentage: true,
          borderStyle: ProgressBarBorderStyle.rounded,
          valueColor: AppTheme.accent,
        ),
        const SizedBox(height: 1),
        Text(
          progress == null
              ? 'Starting...'
              : '${progress.completed}/${progress.total}  ·  ${progress.currentLabel}',
          style: AppTheme.hint,
        ),
      ],
    );
  }
}
