import 'package:nocterm/nocterm.dart';

import '../../../../core/di/injector.dart';
import '../../../device_catalog/domain/enums/device_type.dart';
import '../../domain/enums/config_mode.dart';
import '../../domain/enums/mockup_style.dart';
import '../../domain/enums/resize_fit.dart';
import '../pages/config_mode_page.dart';
import '../pages/device_type_page.dart';
import '../pages/fit_mode_page.dart';
import '../pages/folder_page.dart';
import '../pages/mockup_style_page.dart';
import '../pages/processing_page.dart';
import '../pages/resolution_page.dart';
import '../pages/review_page.dart';
import '../pages/summary_page.dart';
import '../state/wizard_state.dart';
import '../state/wizard_step.dart';
import '../state/wizard_store.dart';
import '../widgets/wizard_scaffold.dart';

/// Root page of the resize wizard. Owns the [WizardStore] and centralizes
/// keyboard handling for every step, delegating rendering to the small
/// per-step page widgets.
class WizardPage extends StatefulComponent {
  const WizardPage({super.key});

  @override
  State<WizardPage> createState() => _WizardPageState();
}

class _WizardPageState extends State<WizardPage> {
  late final WizardStore _store;
  late final TextEditingController _folderController;

  @override
  Component build(BuildContext context) {
    final state = _store.state;
    final (title, stepLabel) = _titleFor(state.step);

    final Component body = switch (state.step) {
      WizardStep.folderInput => FolderInputPage(
        controller: _folderController,
        onSubmitted: _store.submitFolder,
      ),
      WizardStep.deviceTypeSelection => DeviceTypePage(state: state),
      WizardStep.resolutionSelection => ResolutionPage(state: state),
      WizardStep.configModeSelection => ConfigModePage(state: state),
      WizardStep.fitModeSelection => FitModePage(state: state),
      WizardStep.mockupStyleSelection => MockupStylePage(state: state),
      WizardStep.reviewAndConfirm => ReviewPage(state: state),
      WizardStep.processing => ProcessingPage(state: state),
      WizardStep.summary => SummaryPage(state: state),
    };

    final scaffold = WizardScaffold(
      title: title,
      stepLabel: stepLabel,
      errorMessage: state.errorMessage ?? state.folderError,
      footerHint: _footerHintFor(state.step),
      child: body,
    );

    if (state.step == WizardStep.folderInput) {
      return scaffold;
    }

    return Focusable(
      focused: true,
      onKeyEvent: (event) => _handleKey(event, _store.state),
      child: scaffold,
    );
  }

  @override
  void dispose() {
    _store.removeListener(_onStoreChanged);
    _store.dispose();
    _folderController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _store = getIt<WizardStore>();
    _folderController = TextEditingController();
    _store.addListener(_onStoreChanged);
  }

  String _footerHintFor(WizardStep step) => switch (step) {
    WizardStep.folderInput => 'Enter Scan folder   ·   Esc Back to menu',
    WizardStep.deviceTypeSelection =>
      '↑↓ Move   ·   Space Toggle   ·   Enter Next   ·   Esc Back',
    WizardStep.resolutionSelection =>
      '↑↓ Move   ·   Space Toggle   ·   A Select all   ·   Enter Next   ·   Esc Back',
    WizardStep.configModeSelection => '↑↓ Move   ·   Enter Next   ·   Esc Back',
    WizardStep.fitModeSelection => '↑↓ Move   ·   Enter Next   ·   Esc Back',
    WizardStep.mockupStyleSelection =>
      '↑↓ Move   ·   F Toggle format   ·   Enter Next   ·   Esc Back',
    WizardStep.reviewAndConfirm => 'Enter Start   ·   Esc Back',
    WizardStep.processing => 'Please wait...',
    WizardStep.summary => 'Enter Run again   ·   Esc Menu',
  };

  bool _handleKey(KeyboardEvent event, WizardState state) {
    if (event.logicalKey == LogicalKey.escape) {
      if (state.step == WizardStep.summary) return false;
      _store.goBack();
      return true;
    }

    switch (state.step) {
      case WizardStep.deviceTypeSelection:
        if (event.logicalKey == LogicalKey.arrowUp) {
          _store.moveFocus(-1, _itemCountFor(state));
          return true;
        }
        if (event.logicalKey == LogicalKey.arrowDown) {
          _store.moveFocus(1, _itemCountFor(state));
          return true;
        }
        if (event.logicalKey == LogicalKey.space) {
          _store.toggleDeviceTypeAtFocus();
          return true;
        }
        if (event.logicalKey == LogicalKey.enter) {
          _store.confirmDeviceTypeStep();
          return true;
        }
        return false;

      case WizardStep.resolutionSelection:
        if (event.logicalKey == LogicalKey.arrowUp) {
          _store.moveFocus(-1, _itemCountFor(state));
          return true;
        }
        if (event.logicalKey == LogicalKey.arrowDown) {
          _store.moveFocus(1, _itemCountFor(state));
          return true;
        }
        if (event.logicalKey == LogicalKey.space) {
          _store.togglePresetAtFocus();
          return true;
        }
        if (event.character?.toLowerCase() == 'a') {
          _store.selectAllVisiblePresets();
          return true;
        }
        if (event.logicalKey == LogicalKey.enter) {
          _store.confirmResolutionStep();
          return true;
        }
        return false;

      case WizardStep.configModeSelection:
        if (event.logicalKey == LogicalKey.arrowUp) {
          _store.moveFocus(-1, _itemCountFor(state));
          return true;
        }
        if (event.logicalKey == LogicalKey.arrowDown) {
          _store.moveFocus(1, _itemCountFor(state));
          return true;
        }
        if (event.logicalKey == LogicalKey.enter) {
          _store.confirmConfigModeStep();
          return true;
        }
        return false;

      case WizardStep.fitModeSelection:
        if (event.logicalKey == LogicalKey.arrowUp) {
          _store.moveFocus(-1, _itemCountFor(state));
          return true;
        }
        if (event.logicalKey == LogicalKey.arrowDown) {
          _store.moveFocus(1, _itemCountFor(state));
          return true;
        }
        if (event.logicalKey == LogicalKey.enter) {
          _store.confirmFitModeStep();
          return true;
        }
        return false;

      case WizardStep.mockupStyleSelection:
        if (event.logicalKey == LogicalKey.arrowUp) {
          _store.moveFocus(-1, _itemCountFor(state));
          return true;
        }
        if (event.logicalKey == LogicalKey.arrowDown) {
          _store.moveFocus(1, _itemCountFor(state));
          return true;
        }
        if (event.character?.toLowerCase() == 'f') {
          _store.toggleOutputFormat();
          return true;
        }
        if (event.logicalKey == LogicalKey.enter) {
          _store.confirmMockupStyleStep();
          return true;
        }
        return false;

      case WizardStep.reviewAndConfirm:
        if (event.logicalKey == LogicalKey.enter) {
          _store.startProcessing();
          return true;
        }
        return false;

      case WizardStep.summary:
        if (event.logicalKey == LogicalKey.enter) {
          _store.reset();
          return true;
        }
        return false;

      case WizardStep.folderInput:
      case WizardStep.processing:
        return false;
    }
  }

  int _itemCountFor(WizardState state) => switch (state.step) {
    WizardStep.deviceTypeSelection => DeviceType.values.length,
    WizardStep.resolutionSelection => state.currentDevicePresets.length,
    WizardStep.configModeSelection => ConfigMode.values.length,
    WizardStep.fitModeSelection => ResizeFit.values.length,
    WizardStep.mockupStyleSelection => MockupStyle.values.length,
    _ => 0,
  };

  void _onStoreChanged() => setState(() {});

  (String, String) _titleFor(WizardStep step) => switch (step) {
    WizardStep.folderInput => ('Screenshot Resizer', 'Step 1/6 · Folder'),
    WizardStep.deviceTypeSelection => (
      'Screenshot Resizer',
      'Step 2/6 · Devices',
    ),
    WizardStep.resolutionSelection => (
      'Screenshot Resizer',
      'Step 3/7 · Resolutions',
    ),
    WizardStep.configModeSelection => (
      'Screenshot Resizer',
      'Step 4/7 · Config Mode',
    ),
    WizardStep.fitModeSelection => ('Screenshot Resizer', 'Step 5/7 · Fit'),
    WizardStep.mockupStyleSelection => (
      'Screenshot Resizer',
      'Step 6/7 · Style',
    ),
    WizardStep.reviewAndConfirm => ('Screenshot Resizer', 'Step 7/7 · Review'),
    WizardStep.processing => ('Screenshot Resizer', 'Working...'),
    WizardStep.summary => ('Screenshot Resizer', 'Done'),
  };
}
