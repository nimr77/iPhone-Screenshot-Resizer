import 'package:nocterm/nocterm.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/enums/config_mode.dart';
import '../state/wizard_state.dart';

/// Step 6: final summary before the resize job actually starts.
class ReviewPage extends StatelessComponent {
  final WizardState state;

  const ReviewPage({super.key, required this.state});

  @override
  Component build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _row('Source folder', state.folderPath),
        _row('Output folder', '${state.outputFolder} (grouped by device)'),
        _row('Screenshots', '${state.images.length} image(s)'),
        _row('Target resolutions', '${state.selectedPresets.length} preset(s)'),
        if (state.configMode == ConfigMode.single) ...[
          _row('Fit mode', state.fitMode.label),
          _row('Mockup style', state.mockupStyle.label),
        ] else
          for (final type in state.orderedSelectedDeviceTypes)
            _row(
              type.label,
              '${state.fitModeFor(type).label} · ${state.mockupStyleFor(type).label}',
            ),
        _row('Output format', state.outputFormat.label),
        const SizedBox(height: 1),
        Text(
          'This will generate ${state.totalOperations} file(s).',
          style: const TextStyle(
            color: AppTheme.accentSoft,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 1),
        const Text(
          'Press Enter to start, Esc to change options.',
          style: AppTheme.hint,
        ),
      ],
    );
  }

  Component _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 1),
      child: Row(
        children: [
          SizedBox(width: 20, child: Text(label, style: AppTheme.subtitle)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
