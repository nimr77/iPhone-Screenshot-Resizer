import 'package:nocterm/nocterm.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/enums/menu_action.dart';

/// The vertical list of menu rows on the main menu page.
class MenuList extends StatelessComponent {
  const MenuList({super.key, required this.focusedIndex});

  final int focusedIndex;

  @override
  Component build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < MenuAction.values.length; i++)
          _buildRow(MenuAction.values[i], i == focusedIndex),
      ],
    );
  }

  Component _buildRow(MenuAction action, bool focused) {
    final labelStyle = focused
        ? const TextStyle(color: AppTheme.accent, fontWeight: FontWeight.bold)
        : const TextStyle(fontWeight: FontWeight.bold);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 1, vertical: 0),
      color: focused ? const Color.fromRGB(49, 46, 74) : null,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(focused ? '➤ ' : '  ', style: labelStyle),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(action.label, style: labelStyle),
                Text(action.description, style: AppTheme.hint),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
