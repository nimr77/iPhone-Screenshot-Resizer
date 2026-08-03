import 'package:nocterm/nocterm.dart';

import '../../../../core/theme/app_theme.dart';
import '../state/wizard_state.dart';
import '../widgets/selectable_list.dart';

/// Step 3: pick which exact target resolutions to export.
class ResolutionPage extends StatelessComponent {
  final WizardState state;

  const ResolutionPage({super.key, required this.state});

  @override
  Component build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '${state.selectedPresetIds.length} of ${state.availablePresets.length} resolutions selected  ·  Space toggles, A selects all',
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
                  for (final preset in state.availablePresets)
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
