import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../features/app_shell/domain/repositories/version_check_repository.dart';
import '../../features/app_shell/infrastructure/repositories/pub_dev_version_check_repository.dart';
import '../../features/app_shell/presentation/state/app_shell_store.dart';
import '../../features/device_catalog/domain/repositories/device_catalog_repository.dart';
import '../../features/device_catalog/infrastructure/repositories/static_device_catalog_repository.dart';
import '../../features/image_resizer/domain/repositories/file_system_repository.dart';
import '../../features/image_resizer/domain/repositories/image_repository.dart';
import '../../features/image_resizer/domain/usecases/resize_images_usecase.dart';
import '../../features/image_resizer/domain/usecases/scan_folder_usecase.dart';
import '../../features/image_resizer/infrastructure/repositories/image_package_repository.dart';
import '../../features/image_resizer/infrastructure/repositories/io_file_system_repository.dart';
import '../../features/image_resizer/presentation/state/wizard_store.dart';

/// Global service locator instance, configured once in [configureDependencies].
final getIt = GetIt.instance;

/// Wires up every repository, use case and store used across features.
void configureDependencies() {
  getIt
    ..registerLazySingleton<Dio>(Dio.new)
    ..registerLazySingleton<DeviceCatalogRepository>(
      StaticDeviceCatalogRepository.new,
    )
    ..registerLazySingleton<FileSystemRepository>(IoFileSystemRepository.new)
    ..registerLazySingleton<ImageRepository>(ImagePackageRepository.new)
    ..registerFactory<ScanFolderUseCase>(() => ScanFolderUseCase(getIt()))
    ..registerFactory<ResizeImagesUseCase>(
      () => ResizeImagesUseCase(getIt(), getIt()),
    )
    ..registerLazySingleton<VersionCheckRepository>(
      () => PubDevVersionCheckRepository(getIt()),
    )
    ..registerLazySingleton<AppShellStore>(() => AppShellStore(getIt()))
    ..registerFactory<WizardStore>(
      () => WizardStore(
        scanFolderUseCase: getIt(),
        resizeImagesUseCase: getIt(),
        fileSystemRepository: getIt(),
        deviceCatalogRepository: getIt(),
      ),
    );
}
