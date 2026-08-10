import 'package:nocterm/nocterm.dart';

import '../../../../core/theme/app_theme.dart';
import '../state/wizard_state.dart';
import '../widgets/selectable_list.dart';

/// Step 3: pick which exact target resolutions to export, one device at a
/// time when multiple device types were selected.
class ResolutionPage extends StatelessComponent {
  final WizardState state;

  const ResolutionPage({super.key, required this.state});

  @override
  Component build(BuildContext context) {
    final devices = state.orderedSelectedDeviceTypes;
    final presets = state.currentDevicePresets;
    final selectedInDevice = presets
        .where((preset) => state.selectedPresetIds.contains(preset.id))
        .length;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (devices.length > 1)
          Text(
            'Configuring ${devices[state.resolutionDeviceIndex].label} '
            '(${state.resolutionDeviceIndex + 1} of ${devices.length})',
            style: const TextStyle(
              color: AppTheme.accent,
              fontWeight: FontWeight.bold,
            ),
          ),
        Text(
          '$selectedInDevice of ${presets.length} resolutions selected  ·  Space toggles, A selects all',
          style: AppTheme.subtitle,
        ),
        const SizedBox(height: 1),
        Expanded(
          child: ListView(
            keyboardScrollable: false,
            children: [
              SelectableList(
                focusedIndex: state.focusedIndex,
                items: [
                  for (final preset in presets)
                    SelectableListItem(
                      label: preset.displayName,
                      description:
                          '${preset.resolutionLabel}  ·  ${preset.knownDevices}',
                      checked: state.selectedPresetIds.contains(preset.id),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
