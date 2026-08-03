import 'package:nocterm/nocterm.dart';

import '../../../../core/theme/app_theme.dart';

/// A keyboard-navigable list of rows with an optional checkbox per row.
///
/// This widget is purely presentational - all key handling (moving the
/// focus, toggling a checkbox) lives in the owning page/store, since
/// nocterm has no built-in list/checkbox widgets.
class SelectableList extends StatelessComponent {
  final List<SelectableListItem> items;

  final int focusedIndex;
  const SelectableList({
    super.key,
    required this.items,
    required this.focusedIndex,
  });

  @override
  Component build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < items.length; i++)
          _buildRow(items[i], i == focusedIndex),
      ],
    );
  }

  Component _buildRow(SelectableListItem item, bool focused) {
    final prefix = item.checked == null
        ? (focused ? '➤ ' : '  ')
        : (item.checked! ? '[x] ' : '[ ] ');

    final labelStyle = focused
        ? const TextStyle(color: AppTheme.accent, fontWeight: FontWeight.bold)
        : const TextStyle();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 1),
      color: focused ? const Color.fromRGB(49, 46, 74) : null,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(prefix, style: labelStyle),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.label, style: labelStyle),
                if (item.description != null)
                  Text(item.description!, style: AppTheme.hint),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A single row rendered by [SelectableList].
class SelectableListItem {
  final String label;

  final String? description;

  /// `null` means "single-select" (no checkbox, just a highlighted row).
  /// `true`/`false` renders a `[x]`/`[ ]` checkbox for multi-select lists.
  final bool? checked;

  const SelectableListItem({
    required this.label,
    this.description,
    this.checked,
  });
}
