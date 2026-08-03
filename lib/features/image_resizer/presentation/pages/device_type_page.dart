import 'package:nocterm/nocterm.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../device_catalog/domain/enums/device_type.dart';
import '../state/wizard_state.dart';
import '../widgets/selectable_list.dart';

/// Step 2: pick which device categories to generate screenshots for.
class DeviceTypePage extends StatelessComponent {
  final WizardState state;

  const DeviceTypePage({super.key, required this.state});

  @override
  Component build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '${state.images.length} screenshot(s) found in ${state.folderPath}',
          style: AppTheme.subtitle,
        ),
        const SizedBox(height: 1),
        SelectableList(
          focusedIndex: state.focusedIndex,
          items: [
            for (final type in DeviceType.values)
              SelectableListItem(
                label: '${type.label}  ·  ${type.tag}',
                checked: state.selectedDeviceTypes.contains(type),
              ),
          ],
        ),
      ],
    );
  }
}
