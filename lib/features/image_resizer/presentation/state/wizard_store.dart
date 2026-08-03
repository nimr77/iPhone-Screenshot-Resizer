import 'dart:async';

import '../../../../core/error/failures.dart';
import '../../../../core/presentation/store.dart';
import '../../../device_catalog/domain/enums/device_type.dart';
import '../../../device_catalog/domain/repositories/device_catalog_repository.dart';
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
        focusedIndex: 0,
        errorMessage: null,
      ),
    );
  }

  // --- Step 4: fit mode ------------------------------------------------

  void confirmFitModeStep() {
    final fit = ResizeFit.values[state.focusedIndex];
    emit(
      state.copyWith(
        fitMode: fit,
        step: WizardStep.mockupStyleSelection,
        focusedIndex: MockupStyle.values.indexOf(state.mockupStyle),
        errorMessage: null,
      ),
    );
  }

  void confirmMockupStyleStep() {
    final style = MockupStyle.values[state.focusedIndex];
    emit(
      state.copyWith(
        mockupStyle: style,
        step: WizardStep.reviewAndConfirm,
        errorMessage: null,
      ),
    );
  }

  void confirmResolutionStep() {
    if (state.selectedPresetIds.isEmpty) {
      emit(
        state.copyWith(
          errorMessage: const NoResolutionSelectedFailure().message,
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        step: WizardStep.fitModeSelection,
        focusedIndex: ResizeFit.values.indexOf(state.fitMode),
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
    final previous = switch (state.step) {
      WizardStep.deviceTypeSelection => WizardStep.folderInput,
      WizardStep.resolutionSelection => WizardStep.deviceTypeSelection,
      WizardStep.fitModeSelection => WizardStep.resolutionSelection,
      WizardStep.mockupStyleSelection => WizardStep.fitModeSelection,
      WizardStep.reviewAndConfirm => WizardStep.mockupStyleSelection,
      _ => state.step,
    };
    emit(state.copyWith(step: previous, focusedIndex: 0, errorMessage: null));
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
      ..addAll(state.availablePresets.map((p) => p.id));
    emit(state.copyWith(selectedPresetIds: updated, errorMessage: null));
  }

  // --- Step 6: review & run -------------------------------------------

  void startProcessing() {
    final config = ResizeJobConfig(
      sourceFolder: state.folderPath,
      outputFolder: state.outputFolder,
      images: state.images,
      targets: state.selectedPresets,
      fitMode: state.fitMode,
      mockupStyle: state.mockupStyle,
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
    final preset = state.availablePresets[state.focusedIndex];
    final updated = Set<String>.of(state.selectedPresetIds);
    if (!updated.remove(preset.id)) updated.add(preset.id);
    emit(state.copyWith(selectedPresetIds: updated, errorMessage: null));
  }
}
