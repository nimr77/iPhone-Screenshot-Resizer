import 'dart:async';

import '../../../../core/error/failures.dart';
import '../../../../core/presentation/store.dart';
import '../../../device_catalog/domain/enums/device_type.dart';
import '../../../device_catalog/domain/repositories/device_catalog_repository.dart';
import '../../domain/enums/config_mode.dart';
import '../../domain/enums/mockup_style.dart';
import '../../domain/enums/output_image_format.dart';
import '../../domain/enums/resize_fit.dart';
import '../../domain/models/resize_job_config.dart';
import '../../domain/repositories/file_system_repository.dart';
import '../../domain/usecases/resize_images_usecase.dart';
import '../../domain/usecases/scan_folder_usecase.dart';
import 'wizard_state.dart';
import 'wizard_step.dart';

/// Drives the whole resize wizard: folder validation, device/resolution
/// selection, fit & mockup style choice, and the final resize job.
class WizardStore extends Store<WizardState> {
  final ScanFolderUseCase _scanFolderUseCase;

  final ResizeImagesUseCase _resizeImagesUseCase;
  final FileSystemRepository _fileSystemRepository;
  final DeviceCatalogRepository _deviceCatalogRepository;
  StreamSubscription<void>? _progressSubscription;

  WizardStore({
    required ScanFolderUseCase scanFolderUseCase,
    required ResizeImagesUseCase resizeImagesUseCase,
    required FileSystemRepository fileSystemRepository,
    required DeviceCatalogRepository deviceCatalogRepository,
  }) : _scanFolderUseCase = scanFolderUseCase,
       _resizeImagesUseCase = resizeImagesUseCase,
       _fileSystemRepository = fileSystemRepository,
       _deviceCatalogRepository = deviceCatalogRepository,
       super(WizardState.initial());

  // --- Step 4: config mode ---------------------------------------------

  void confirmConfigModeStep() {
    final mode = ConfigMode.values[state.focusedIndex];
    final firstDevice = state.orderedSelectedDeviceTypes.first;
    emit(
      state.copyWith(
        configMode: mode,
        step: WizardStep.fitModeSelection,
        configDeviceIndex: 0,
        focusedIndex: ResizeFit.values.indexOf(
          mode == ConfigMode.perDevice
              ? state.fitModeFor(firstDevice)
              : state.fitMode,
        ),
        errorMessage: null,
      ),
    );
  }

  void confirmDeviceTypeStep() {
    if (state.selectedDeviceTypes.isEmpty) {
      emit(
        state.copyWith(
          errorMessage: const NoDeviceTypeSelectedFailure().message,
        ),
      );
      return;
    }
    final presets = _deviceCatalogRepository.getPresetsForTypes(
      state.selectedDeviceTypes,
    );
    emit(
      state.copyWith(
        step: WizardStep.resolutionSelection,
        availablePresets: presets,
        resolutionDeviceIndex: 0,
        focusedIndex: 0,
        errorMessage: null,
      ),
    );
  }

  // --- Step 5: fit mode --------------------------------------------------

  void confirmFitModeStep() {
    final fit = ResizeFit.values[state.focusedIndex];

    if (state.configMode == ConfigMode.perDevice) {
      final devices = state.orderedSelectedDeviceTypes;
      final current = devices[state.configDeviceIndex];
      final updated = Map<DeviceType, ResizeFit>.of(state.perDeviceFitMode)
        ..[current] = fit;
      final nextIndex = state.configDeviceIndex + 1;

      if (nextIndex < devices.length) {
        emit(
          state.copyWith(
            perDeviceFitMode: updated,
            configDeviceIndex: nextIndex,
            focusedIndex: ResizeFit.values.indexOf(
              updated[devices[nextIndex]] ?? state.fitMode,
            ),
            errorMessage: null,
          ),
        );
        return;
      }

      emit(
        state.copyWith(
          perDeviceFitMode: updated,
          step: WizardStep.mockupStyleSelection,
          configDeviceIndex: 0,
          focusedIndex: MockupStyle.values.indexOf(
            state.perDeviceMockupStyle[devices.first] ?? state.mockupStyle,
          ),
          errorMessage: null,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        fitMode: fit,
        step: WizardStep.mockupStyleSelection,
        focusedIndex: MockupStyle.values.indexOf(state.mockupStyle),
        errorMessage: null,
      ),
    );
  }

  // --- Step 6: mockup style ----------------------------------------------

  void confirmMockupStyleStep() {
    final style = MockupStyle.values[state.focusedIndex];

    if (state.configMode == ConfigMode.perDevice) {
      final devices = state.orderedSelectedDeviceTypes;
      final current = devices[state.configDeviceIndex];
      final updated = Map<DeviceType, MockupStyle>.of(
        state.perDeviceMockupStyle,
      )..[current] = style;
      final nextIndex = state.configDeviceIndex + 1;

      if (nextIndex < devices.length) {
        emit(
          state.copyWith(
            perDeviceMockupStyle: updated,
            configDeviceIndex: nextIndex,
            focusedIndex: MockupStyle.values.indexOf(
              updated[devices[nextIndex]] ?? state.mockupStyle,
            ),
            errorMessage: null,
          ),
        );
        return;
      }

      emit(
        state.copyWith(
          perDeviceMockupStyle: updated,
          step: WizardStep.reviewAndConfirm,
          configDeviceIndex: 0,
          errorMessage: null,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        mockupStyle: style,
        step: WizardStep.reviewAndConfirm,
        errorMessage: null,
      ),
    );
  }

  void confirmResolutionStep() {
    if (state.currentDevicePresets.every(
      (preset) => !state.selectedPresetIds.contains(preset.id),
    )) {
      emit(
        state.copyWith(
          errorMessage: const NoResolutionSelectedFailure().message,
        ),
      );
      return;
    }

    final devices = state.orderedSelectedDeviceTypes;
    final nextDeviceIndex = state.resolutionDeviceIndex + 1;
    if (nextDeviceIndex < devices.length) {
      emit(
        state.copyWith(
          resolutionDeviceIndex: nextDeviceIndex,
          focusedIndex: 0,
          errorMessage: null,
        ),
      );
      return;
    }

    final hasMultipleDeviceTypes = devices.length > 1;
    emit(
      state.copyWith(
        step: hasMultipleDeviceTypes
            ? WizardStep.configModeSelection
            : WizardStep.fitModeSelection,
        configMode: ConfigMode.single,
        configDeviceIndex: 0,
        focusedIndex: hasMultipleDeviceTypes
            ? ConfigMode.values.indexOf(ConfigMode.single)
            : ResizeFit.values.indexOf(state.fitMode),
        errorMessage: null,
      ),
    );
  }

  @override
  void dispose() {
    _progressSubscription?.cancel();
    super.dispose();
  }

  // --- Navigation -----------------------------------------------------

  void goBack() {
    switch (state.step) {
      case WizardStep.resolutionSelection:
        _goBackFromResolution();
        return;
      case WizardStep.fitModeSelection:
        _goBackFromFitMode();
        return;
      case WizardStep.mockupStyleSelection:
        _goBackFromMockupStyle();
        return;
      case WizardStep.reviewAndConfirm:
        final devices = state.orderedSelectedDeviceTypes;
        emit(
          state.copyWith(
            step: WizardStep.mockupStyleSelection,
            configDeviceIndex: state.configMode == ConfigMode.perDevice
                ? devices.length - 1
                : 0,
            errorMessage: null,
          ),
        );
        return;
      default:
        final previous = switch (state.step) {
          WizardStep.deviceTypeSelection => WizardStep.folderInput,
          WizardStep.configModeSelection => WizardStep.resolutionSelection,
          _ => state.step,
        };
        emit(
          state.copyWith(
            step: previous,
            resolutionDeviceIndex: previous == WizardStep.resolutionSelection
                ? (state.orderedSelectedDeviceTypes.length - 1).clamp(
                    0,
                    1 << 30,
                  )
                : state.resolutionDeviceIndex,
            focusedIndex: 0,
            errorMessage: null,
          ),
        );
    }
  }

  // --- Step 2: device type -------------------------------------------------

  void moveFocus(int delta, int itemCount) {
    if (itemCount == 0) return;
    final next = (state.focusedIndex + delta) % itemCount;
    emit(state.copyWith(focusedIndex: next < 0 ? next + itemCount : next));
  }

  /// Restarts the wizard from scratch, used from the summary screen.
  void reset() {
    _progressSubscription?.cancel();
    emit(WizardState.initial());
  }

  void selectAllVisiblePresets() {
    final updated = Set<String>.of(state.selectedPresetIds)
      ..addAll(state.currentDevicePresets.map((p) => p.id));
    emit(state.copyWith(selectedPresetIds: updated, errorMessage: null));
  }

  // --- Step 6: review & run -------------------------------------------

  void startProcessing() {
    final config = ResizeJobConfig(
      sourceFolder: state.folderPath,
      outputFolder: state.outputFolder,
      images: state.images,
      targets: state.resizeTargets,
      outputFormat: state.outputFormat,
    );

    emit(
      state.copyWith(
        step: WizardStep.processing,
        progress: null,
        errorMessage: null,
      ),
    );

    _progressSubscription?.cancel();
    _progressSubscription = _resizeImagesUseCase(config).listen(
      (progress) => emit(state.copyWith(progress: progress)),
      onDone: () => emit(state.copyWith(step: WizardStep.summary)),
      onError: (Object error) => emit(
        state.copyWith(
          step: WizardStep.summary,
          errorMessage: error.toString(),
        ),
      ),
    );
  }

  // --- Step 1: folder ----------------------------------------------------

  void submitFolder(String rawPath) {
    final path = rawPath.trim();
    try {
      final images = _scanFolderUseCase(path);
      emit(
        state.copyWith(
          folderPath: path,
          outputFolder: _fileSystemRepository.buildOutputFolder(path),
          images: images,
          folderError: null,
          step: WizardStep.deviceTypeSelection,
          focusedIndex: 0,
          errorMessage: null,
        ),
      );
    } on AppFailure catch (failure) {
      emit(state.copyWith(folderError: failure.message));
    }
  }

  void toggleDeviceTypeAtFocus() {
    final type = DeviceType.values[state.focusedIndex];
    final updated = Set<DeviceType>.of(state.selectedDeviceTypes);
    if (!updated.remove(type)) updated.add(type);
    emit(state.copyWith(selectedDeviceTypes: updated, errorMessage: null));
  }

  // --- Step 5: mockup style ------------------------------------------------

  void toggleOutputFormat() {
    final next = state.outputFormat == OutputImageFormat.png
        ? OutputImageFormat.jpg
        : OutputImageFormat.png;
    emit(state.copyWith(outputFormat: next));
  }

  // --- Step 3: resolution --------------------------------------------------

  void togglePresetAtFocus() {
    final preset = state.currentDevicePresets[state.focusedIndex];
    final updated = Set<String>.of(state.selectedPresetIds);
    if (!updated.remove(preset.id)) updated.add(preset.id);
    emit(state.copyWith(selectedPresetIds: updated, errorMessage: null));
  }

  void _goBackFromFitMode() {
    if (state.configMode == ConfigMode.perDevice &&
        state.configDeviceIndex > 0) {
      final previousIndex = state.configDeviceIndex - 1;
      emit(
        state.copyWith(
          configDeviceIndex: previousIndex,
          focusedIndex: ResizeFit.values.indexOf(
            state.fitModeFor(state.orderedSelectedDeviceTypes[previousIndex]),
          ),
          errorMessage: null,
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        step: state.selectedDeviceTypes.length > 1
            ? WizardStep.configModeSelection
            : WizardStep.resolutionSelection,
        focusedIndex: ConfigMode.values.indexOf(state.configMode),
        errorMessage: null,
      ),
    );
  }

  void _goBackFromMockupStyle() {
    if (state.configMode == ConfigMode.perDevice &&
        state.configDeviceIndex > 0) {
      final previousIndex = state.configDeviceIndex - 1;
      emit(
        state.copyWith(
          configDeviceIndex: previousIndex,
          focusedIndex: MockupStyle.values.indexOf(
            state.mockupStyleFor(
              state.orderedSelectedDeviceTypes[previousIndex],
            ),
          ),
          errorMessage: null,
        ),
      );
      return;
    }
    final devices = state.orderedSelectedDeviceTypes;
    final lastIndex = devices.length - 1;
    emit(
      state.copyWith(
        step: WizardStep.fitModeSelection,
        configDeviceIndex: state.configMode == ConfigMode.perDevice
            ? lastIndex
            : 0,
        focusedIndex: ResizeFit.values.indexOf(
          state.configMode == ConfigMode.perDevice
              ? state.fitModeFor(devices[lastIndex])
              : state.fitMode,
        ),
        errorMessage: null,
      ),
    );
  }

  void _goBackFromResolution() {
    if (state.resolutionDeviceIndex > 0) {
      emit(
        state.copyWith(
          resolutionDeviceIndex: state.resolutionDeviceIndex - 1,
          focusedIndex: 0,
          errorMessage: null,
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        step: WizardStep.deviceTypeSelection,
        focusedIndex: 0,
        errorMessage: null,
      ),
    );
  }
}
