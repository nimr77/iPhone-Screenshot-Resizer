import 'package:nocterm/nocterm.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/enums/config_mode.dart';
import '../state/wizard_state.dart';
import '../widgets/selectable_list.dart';

/// Step shown only when more than one device type is selected: choose
/// whether every device shares one fit mode/mockup style config, or each
/// device is configured individually.
class ConfigModePage extends StatelessComponent {
  final WizardState state;

  const ConfigModePage({super.key, required this.state});

  @override
  Component build(BuildContext context) {
    final devices = state.orderedSelectedDeviceTypes
        .map((type) => type.label)
        .join(', ');

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'You selected multiple device types ($devices). '
          'How should fit mode & mockup style be configured?',
          style: AppTheme.subtitle,
        ),
        const SizedBox(height: 1),
        SelectableList(
          focusedIndex: state.focusedIndex,
          items: [
            for (final mode in ConfigMode.values)
              SelectableListItem(
                label: mode.label,
                description: mode.description,
              ),
          ],
        ),
      ],
    );
  }
}
