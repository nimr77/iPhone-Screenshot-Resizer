import '../enums/device_type.dart';
import '../models/device_preset.dart';

/// Read-only access to the catalog of known device resolutions.
abstract class DeviceCatalogRepository {
  /// All device types that have at least one preset.
  List<DeviceType> get availableTypes;

  /// All presets, regardless of device type.
  List<DevicePreset> getAllPresets();

  /// Presets belonging to a single [type].
  List<DevicePreset> getPresetsFor(DeviceType type);

  /// Presets belonging to any of [types], preserving catalog order.
  List<DevicePreset> getPresetsForTypes(Set<DeviceType> types);
}
