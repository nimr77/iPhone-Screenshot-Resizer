import 'package:nocterm/nocterm.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/enums/config_mode.dart';
import '../../domain/enums/mockup_style.dart';
import '../state/wizard_state.dart';
import '../widgets/selectable_list.dart';

/// Step 5: choose a mockup presentation style, plus the output format.
class MockupStylePage extends StatelessComponent {
  final WizardState state;

  const MockupStylePage({super.key, required this.state});

  @override
  Component build(BuildContext context) {
    final devices = state.orderedSelectedDeviceTypes;
    final perDevice = state.configMode == ConfigMode.perDevice;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (perDevice)
          Text(
            'Configuring ${devices[state.configDeviceIndex].label} '
            '(${state.configDeviceIndex + 1} of ${devices.length})',
            style: const TextStyle(
              color: AppTheme.accent,
              fontWeight: FontWeight.bold,
            ),
          ),
        const Text(
          'Pick a mockup style for the exported screenshots.',
          style: AppTheme.subtitle,
        ),
        const SizedBox(height: 1),
        SelectableList(
          focusedIndex: state.focusedIndex,
          items: [
            for (final style in MockupStyle.values)
              SelectableListItem(
                label: style.label,
                description: style.description,
              ),
          ],
        ),
        const SizedBox(height: 1),
        Text(
          'Output format: ${state.outputFormat.label}   (press F to toggle)',
          style: AppTheme.hint,
        ),
      ],
    );
  }
}
