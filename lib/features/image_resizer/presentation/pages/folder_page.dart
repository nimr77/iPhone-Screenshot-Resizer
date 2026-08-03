import 'package:nocterm/nocterm.dart';

import '../../../../core/theme/app_theme.dart';

/// Step 1: ask the user for the folder containing raw screenshots.
class FolderInputPage extends StatelessComponent {
  final TextEditingController controller;

  final ValueChanged<String> onSubmitted;
  const FolderInputPage({
    super.key,
    required this.controller,
    required this.onSubmitted,
  });

  @override
  Component build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text('Where are your raw screenshots?', style: AppTheme.subtitle),
        const SizedBox(height: 1),
        TextField(
          controller: controller,
          focused: true,
          placeholder: '/path/to/screenshots',
          onSubmitted: onSubmitted,
          decoration: InputDecoration(border: AppTheme.borderFocused),
        ),
        const SizedBox(height: 1),
        const Text(
          'Press Enter to scan the folder for PNG/JPG images.',
          style: AppTheme.hint,
        ),
      ],
    );
  }
}
