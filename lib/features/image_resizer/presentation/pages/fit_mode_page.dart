import 'package:nocterm/nocterm.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/enums/resize_fit.dart';
import '../state/wizard_state.dart';
import '../widgets/selectable_list.dart';

/// Step 4: choose how the screenshot is fit into the target canvas.
class FitModePage extends StatelessComponent {
  final WizardState state;

  const FitModePage({super.key, required this.state});

  @override
  Component build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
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
