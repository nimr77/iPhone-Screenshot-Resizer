/// Orientation of a device preset. Some device types (Mac, Apple TV, Apple
/// Watch) are only ever presented in a single natural orientation.
enum DeviceOrientation {
  portrait,
  landscape;

  String get label =>
      this == DeviceOrientation.portrait ? 'Portrait' : 'Landscape';
}
