import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../device_catalog/domain/enums/device_type.dart';
import '../../../device_catalog/domain/models/device_preset.dart';
import '../../domain/enums/mockup_style.dart';
import '../../domain/enums/output_image_format.dart';
import '../../domain/enums/resize_fit.dart';
import '../../domain/models/image_asset.dart';
import '../../domain/models/resize_progress.dart';
import 'wizard_step.dart';

part 'wizard_state.freezed.dart';

/// Full UI state of the resize wizard, driven entirely by [WizardStore].
@freezed
abstract class WizardState with _$WizardState {
  const factory WizardState({
    required WizardStep step,
    required String folderPath,
    required String outputFolder,
    String? folderError,
    required List<ImageAsset> images,
    required Set<DeviceType> selectedDeviceTypes,
    required Set<String> selectedPresetIds,
    required List<DevicePreset> availablePresets,
    required ResizeFit fitMode,
    required MockupStyle mockupStyle,
    required OutputImageFormat outputFormat,
    ResizeProgress? progress,
    String? errorMessage,
    required int focusedIndex,
  }) = _WizardState;

  factory WizardState.initial() => const WizardState(
    step: WizardStep.folderInput,
    folderPath: '',
    outputFolder: '',
    images: [],
    selectedDeviceTypes: {},
    selectedPresetIds: {},
    availablePresets: [],
    fitMode: ResizeFit.contain,
    mockupStyle: MockupStyle.plain,
    outputFormat: OutputImageFormat.png,
    focusedIndex: 0,
  );

  const WizardState._();

  List<DevicePreset> get selectedPresets => availablePresets
      .where((preset) => selectedPresetIds.contains(preset.id))
      .toList(growable: false);

  int get totalOperations => images.length * selectedPresets.length;
}
