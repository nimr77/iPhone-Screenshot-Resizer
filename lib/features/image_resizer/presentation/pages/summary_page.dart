import 'package:nocterm/nocterm.dart';

import '../../../../core/theme/app_theme.dart';
import '../state/wizard_state.dart';

/// Step 8: final results of the resize job.
class SummaryPage extends StatelessComponent {
  final WizardState state;

  const SummaryPage({super.key, required this.state});

  @override
  Component build(BuildContext context) {
    final progress = state.progress;
    final failures =
        progress?.outcomes.where((o) => !o.success).toList() ?? const [];

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '✓ ${progress?.successCount ?? 0} succeeded   ✗ ${progress?.failureCount ?? 0} failed',
          style: (progress?.failureCount ?? 0) > 0
              ? AppTheme.errorText
              : AppTheme.successText,
        ),
        const SizedBox(height: 1),
        Text('Saved to: ${state.outputFolder}', style: AppTheme.subtitle),
        if (failures.isNotEmpty) ...[
          const SizedBox(height: 1),
          const Text('Failures:', style: AppTheme.errorText),
          for (final failure in failures.take(5))
            Text(
              '  • ${failure.sourceFileName} → ${failure.target.displayName}: ${failure.errorMessage}',
              style: AppTheme.hint,
            ),
        ],
        const SizedBox(height: 1),
        const Text(
          'Press Enter to run again, Esc to return to the menu.',
          style: AppTheme.hint,
        ),
      ],
    );
  }
}
