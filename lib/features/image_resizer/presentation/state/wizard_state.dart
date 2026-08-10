import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../device_catalog/domain/enums/device_type.dart';
import '../../../device_catalog/domain/models/device_preset.dart';
import '../../domain/enums/config_mode.dart';
import '../../domain/enums/mockup_style.dart';
import '../../domain/enums/output_image_format.dart';
import '../../domain/enums/resize_fit.dart';
import '../../domain/models/image_asset.dart';
import '../../domain/models/resize_progress.dart';
import '../../domain/models/resize_target.dart';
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
    required int resolutionDeviceIndex,
    required ResizeFit fitMode,
    required MockupStyle mockupStyle,
    required OutputImageFormat outputFormat,
    required ConfigMode configMode,
    required Map<DeviceType, ResizeFit> perDeviceFitMode,
    required Map<DeviceType, MockupStyle> perDeviceMockupStyle,
    required int configDeviceIndex,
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
    resolutionDeviceIndex: 0,
    fitMode: ResizeFit.contain,
    mockupStyle: MockupStyle.plain,
    outputFormat: OutputImageFormat.png,
    configMode: ConfigMode.single,
    perDeviceFitMode: {},
    perDeviceMockupStyle: {},
    configDeviceIndex: 0,
    focusedIndex: 0,
  );

  const WizardState._();

  /// The device type currently being configured, when [configMode] is
  /// [ConfigMode.perDevice]. `null` once every device has been configured.
  DeviceType? get currentConfigDeviceType {
    final devices = orderedSelectedDeviceTypes;
    if (configDeviceIndex < 0 || configDeviceIndex >= devices.length) {
      return null;
    }
    return devices[configDeviceIndex];
  }

  /// The subset of [availablePresets] belonging to
  /// [currentResolutionDeviceType] — the list shown on the resolution
  /// selection screen for the device currently being paged through.
  List<DevicePreset> get currentDevicePresets {
    final type = currentResolutionDeviceType;
    if (type == null) return const [];
    return availablePresets
        .where((preset) => preset.type == type)
        .toList(growable: false);
  }

  /// The device type whose resolutions are currently being picked, when
  /// multiple device types are selected. `null` if none are selected yet.
  DeviceType? get currentResolutionDeviceType {
    final devices = orderedSelectedDeviceTypes;
    if (resolutionDeviceIndex < 0 || resolutionDeviceIndex >= devices.length) {
      return null;
    }
    return devices[resolutionDeviceIndex];
  }

  /// [selectedDeviceTypes] in the catalog's natural display order, so the
  /// per-device config loop always visits devices in a predictable order.
  List<DeviceType> get orderedSelectedDeviceTypes => DeviceType.values
      .where(selectedDeviceTypes.contains)
      .toList(growable: false);

  /// The final per-preset render targets, resolving each preset's fit mode
  /// & mockup style from the single or per-device config.
  List<ResizeTarget> get resizeTargets => [
    for (final preset in selectedPresets)
      ResizeTarget(
        preset: preset,
        fitMode: fitModeFor(preset.type),
        mockupStyle: mockupStyleFor(preset.type),
      ),
  ];

  List<DevicePreset> get selectedPresets => availablePresets
      .where((preset) => selectedPresetIds.contains(preset.id))
      .toList(growable: false);

  int get totalOperations => images.length * selectedPresets.length;

  ResizeFit fitModeFor(DeviceType type) => perDeviceFitMode[type] ?? fitMode;

  MockupStyle mockupStyleFor(DeviceType type) =>
      perDeviceMockupStyle[type] ?? mockupStyle;
}
