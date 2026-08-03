import 'package:nocterm/nocterm.dart';

import '../../../../core/theme/app_theme.dart';

/// Consistent chrome (title, error banner, footer key hints) wrapped around
/// every wizard step's body.
class WizardScaffold extends StatelessComponent {
  final String title;

  final String stepLabel;
  final Component child;
  final String? errorMessage;
  final String footerHint;
  const WizardScaffold({
    super.key,
    required this.title,
    required this.stepLabel,
    required this.child,
    this.errorMessage,
    this.footerHint = 'Esc Back',
  });

  @override
  Component build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: AppTheme.title),
              Text(stepLabel, style: AppTheme.subtitle),
            ],
          ),
          const SizedBox(height: 1),
          if (errorMessage != null) ...[
            Text(errorMessage!, style: AppTheme.errorText),
            const SizedBox(height: 1),
          ],
          Expanded(child: child),
          const SizedBox(height: 1),
          Text(footerHint, style: AppTheme.hint),
        ],
      ),
    );
  }
}
