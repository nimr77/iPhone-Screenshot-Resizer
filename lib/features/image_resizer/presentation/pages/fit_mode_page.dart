import 'package:nocterm/nocterm.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/enums/config_mode.dart';
import '../../domain/enums/resize_fit.dart';
import '../state/wizard_state.dart';
import '../widgets/selectable_list.dart';

/// Step 4: choose how the screenshot is fit into the target canvas.
class FitModePage extends StatelessComponent {
  final WizardState state;

  const FitModePage({super.key, required this.state});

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
          'How should screenshots be fit into each resolution?',
          style: AppTheme.subtitle,
        ),
        const SizedBox(height: 1),
        SelectableList(
          focusedIndex: state.focusedIndex,
          items: [
            for (final fit in ResizeFit.values)
              SelectableListItem(
                label: fit.label,
                description: fit.description,
              ),
          ],
        ),
      ],
    );
  }
}
