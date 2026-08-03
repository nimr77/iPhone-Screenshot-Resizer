import 'package:nocterm/nocterm.dart';

import '../../../../core/di/injector.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/enums/device_type.dart';
import '../../domain/repositories/device_catalog_repository.dart';

/// Read-only browsing screen listing every device resolution in the catalog,
/// grouped by device type.
class DeviceCatalogPage extends StatelessComponent {
  const DeviceCatalogPage({super.key});

  @override
  Component build(BuildContext context) {
    final repository = getIt<DeviceCatalogRepository>();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Device Catalog', style: AppTheme.title),
          const SizedBox(height: 1),
          Expanded(
            child: ListView(
              keyboardScrollable: true,
              children: [
                for (final type in DeviceType.values)
                  _buildTypeSection(repository, type),
              ],
            ),
          ),
          const SizedBox(height: 1),
          const Text('↑↓ Scroll   ·   Esc Back', style: AppTheme.hint),
        ],
      ),
    );
  }

  Component _buildTypeSection(
    DeviceCatalogRepository repository,
    DeviceType type,
  ) {
    final presets = repository.getPresetsFor(type);
    if (presets.isEmpty) return const SizedBox();

    return Padding(
      padding: const EdgeInsets.only(bottom: 1),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            type.label,
            style: const TextStyle(
              color: AppTheme.accent,
              fontWeight: FontWeight.bold,
            ),
          ),
          for (final preset in presets)
            Padding(
              padding: const EdgeInsets.only(left: 2),
              child: Row(
                children: [
                  SizedBox(width: 28, child: Text(preset.displayName)),
                  SizedBox(
                    width: 14,
                    child: Text(
                      preset.resolutionLabel,
                      style: AppTheme.subtitle,
                    ),
                  ),
                  Expanded(
                    child: Text(preset.knownDevices, style: AppTheme.hint),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
