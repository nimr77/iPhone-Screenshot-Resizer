import '../../domain/enums/device_orientation.dart';
import '../../domain/enums/device_type.dart';
import '../../domain/models/device_preset.dart';
import '../../domain/repositories/device_catalog_repository.dart';

/// Hard-coded catalog of App Store / Play Store submission resolutions.
///
/// This is intentionally an *infrastructure* detail: swapping it for a
/// remote-backed repository later only requires implementing
/// [DeviceCatalogRepository] again, nothing above this layer changes.
class StaticDeviceCatalogRepository implements DeviceCatalogRepository {
  final List<DevicePreset> _presets;

  StaticDeviceCatalogRepository() : _presets = _buildCatalog();

  @override
  List<DeviceType> get availableTypes => DeviceType.values;

  @override
  List<DevicePreset> getAllPresets() => List.unmodifiable(_presets);

  @override
  List<DevicePreset> getPresetsFor(DeviceType type) =>
      _presets.where((p) => p.type == type).toList(growable: false);

  @override
  List<DevicePreset> getPresetsForTypes(Set<DeviceType> types) =>
      _presets.where((p) => types.contains(p.type)).toList(growable: false);

  static List<DevicePreset> _buildCatalog() {
    final presets = <DevicePreset>[];

    void addPair({
      required DeviceType type,
      required String sizeLabel,
      required int width,
      required int height,
      required String knownDevices,
    }) {
      presets
        ..add(
          DevicePreset(
            id: '${type.name}_${sizeLabel}_portrait',
            type: type,
            orientation: DeviceOrientation.portrait,
            sizeLabel: sizeLabel,
            width: width,
            height: height,
            knownDevices: knownDevices,
          ),
        )
        ..add(
          DevicePreset(
            id: '${type.name}_${sizeLabel}_landscape',
            type: type,
            orientation: DeviceOrientation.landscape,
            sizeLabel: sizeLabel,
            width: height,
            height: width,
            knownDevices: knownDevices,
          ),
        );
    }

    void addSingle({
      required DeviceType type,
      required DeviceOrientation orientation,
      required String sizeLabel,
      required int width,
      required int height,
      required String knownDevices,
    }) {
      presets.add(
        DevicePreset(
          id: '${type.name}_${sizeLabel}_${orientation.name}',
          type: type,
          orientation: orientation,
          sizeLabel: sizeLabel,
          width: width,
          height: height,
          knownDevices: knownDevices,
        ),
      );
    }

    // --- iPhone ---------------------------------------------------------
    addPair(
      type: DeviceType.iphone,
      sizeLabel: '6.9"',
      width: 1320,
      height: 2868,
      knownDevices: 'iPhone 16/15 Pro Max',
    );
    addPair(
      type: DeviceType.iphone,
      sizeLabel: '6.7"',
      width: 1284,
      height: 2778,
      knownDevices: 'iPhone 14/13/12 Pro Max',
    );
    addPair(
      type: DeviceType.iphone,
      sizeLabel: '6.5"',
      width: 1242,
      height: 2688,
      knownDevices: 'iPhone 11 Pro Max, XS Max',
    );
    addPair(
      type: DeviceType.iphone,
      sizeLabel: '6.1"',
      width: 1179,
      height: 2556,
      knownDevices: 'iPhone 15/14 Pro, 13/12',
    );
    addPair(
      type: DeviceType.iphone,
      sizeLabel: '5.8"',
      width: 1125,
      height: 2436,
      knownDevices: 'iPhone 11 Pro, XS, X',
    );
    addPair(
      type: DeviceType.iphone,
      sizeLabel: '5.5"',
      width: 1242,
      height: 2208,
      knownDevices: 'iPhone 8/7/6s Plus',
    );
    addPair(
      type: DeviceType.iphone,
      sizeLabel: '4.7"',
      width: 750,
      height: 1334,
      knownDevices: 'iPhone SE, 8, 7, 6s',
    );

    // --- iPad -------------------------------------------------------------
    addPair(
      type: DeviceType.ipad,
      sizeLabel: '13"',
      width: 2064,
      height: 2752,
      knownDevices: 'iPad Pro 13" (M4)',
    );
    addPair(
      type: DeviceType.ipad,
      sizeLabel: '12.9"',
      width: 2048,
      height: 2732,
      knownDevices: 'iPad Pro 12.9" (all gens)',
    );
    addPair(
      type: DeviceType.ipad,
      sizeLabel: '11"',
      width: 1668,
      height: 2388,
      knownDevices: 'iPad Pro 11", iPad Air',
    );
    addPair(
      type: DeviceType.ipad,
      sizeLabel: '10.9"',
      width: 1640,
      height: 2360,
      knownDevices: 'iPad Air, iPad (10th gen)',
    );
    addPair(
      type: DeviceType.ipad,
      sizeLabel: '9.7"',
      width: 1536,
      height: 2048,
      knownDevices: 'iPad (legacy), iPad mini 4',
    );

    // --- Mac (always landscape) -------------------------------------------
    addSingle(
      type: DeviceType.mac,
      orientation: DeviceOrientation.landscape,
      sizeLabel: '27" 5K',
      width: 5120,
      height: 2880,
      knownDevices: 'iMac 27" 5K Retina',
    );
    addSingle(
      type: DeviceType.mac,
      orientation: DeviceOrientation.landscape,
      sizeLabel: '24" 4.5K',
      width: 4480,
      height: 2520,
      knownDevices: 'iMac 24" (M1/M3)',
    );
    addSingle(
      type: DeviceType.mac,
      orientation: DeviceOrientation.landscape,
      sizeLabel: '16"',
      width: 3456,
      height: 2234,
      knownDevices: 'MacBook Pro 16"',
    );
    addSingle(
      type: DeviceType.mac,
      orientation: DeviceOrientation.landscape,
      sizeLabel: '15"',
      width: 2880,
      height: 1800,
      knownDevices: 'MacBook Pro/Air 15"',
    );
    addSingle(
      type: DeviceType.mac,
      orientation: DeviceOrientation.landscape,
      sizeLabel: '14"',
      width: 3024,
      height: 1964,
      knownDevices: 'MacBook Pro 14"',
    );
    addSingle(
      type: DeviceType.mac,
      orientation: DeviceOrientation.landscape,
      sizeLabel: '13"',
      width: 2560,
      height: 1600,
      knownDevices: 'MacBook Pro/Air 13"',
    );
    addSingle(
      type: DeviceType.mac,
      orientation: DeviceOrientation.landscape,
      sizeLabel: 'Standard HD',
      width: 1440,
      height: 900,
      knownDevices: 'Standard resolution displays',
    );
    addSingle(
      type: DeviceType.mac,
      orientation: DeviceOrientation.landscape,
      sizeLabel: 'Minimum',
      width: 1280,
      height: 800,
      knownDevices: 'Minimum App Store requirement',
    );

    // --- Android phones -----------------------------------------------------
    addPair(
      type: DeviceType.androidPhone,
      sizeLabel: 'HD+',
      width: 720,
      height: 1600,
      knownDevices: 'Budget Android phones',
    );
    addPair(
      type: DeviceType.androidPhone,
      sizeLabel: 'FHD+',
      width: 1080,
      height: 2340,
      knownDevices: 'Pixel, Galaxy S series',
    );
    addPair(
      type: DeviceType.androidPhone,
      sizeLabel: 'QHD+',
      width: 1440,
      height: 3120,
      knownDevices: 'Galaxy S Ultra, flagship phones',
    );

    // --- Android tablets ------------------------------------------------
    addPair(
      type: DeviceType.androidTablet,
      sizeLabel: '10.9"',
      width: 1600,
      height: 2560,
      knownDevices: 'Galaxy Tab, Pixel Tablet',
    );

    // --- Apple Watch (portrait only) -------------------------------------
    addSingle(
      type: DeviceType.appleWatch,
      orientation: DeviceOrientation.portrait,
      sizeLabel: '41mm',
      width: 352,
      height: 430,
      knownDevices: 'Apple Watch Series 41mm',
    );
    addSingle(
      type: DeviceType.appleWatch,
      orientation: DeviceOrientation.portrait,
      sizeLabel: '45mm',
      width: 396,
      height: 484,
      knownDevices: 'Apple Watch Series 45mm',
    );
    addSingle(
      type: DeviceType.appleWatch,
      orientation: DeviceOrientation.portrait,
      sizeLabel: '49mm Ultra',
      width: 410,
      height: 502,
      knownDevices: 'Apple Watch Ultra',
    );

    // --- Apple TV (landscape only) ---------------------------------------
    addSingle(
      type: DeviceType.appleTv,
      orientation: DeviceOrientation.landscape,
      sizeLabel: 'HD',
      width: 1920,
      height: 1080,
      knownDevices: 'Apple TV HD',
    );
    addSingle(
      type: DeviceType.appleTv,
      orientation: DeviceOrientation.landscape,
      sizeLabel: '4K',
      width: 3840,
      height: 2160,
      knownDevices: 'Apple TV 4K',
    );

    return presets;
  }
}
