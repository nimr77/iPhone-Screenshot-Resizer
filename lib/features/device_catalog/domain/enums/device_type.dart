/// Broad category of physical device a screenshot resolution targets.
enum DeviceType {
  iphone,
  ipad,
  mac,
  androidPhone,
  androidTablet,
  appleWatch,
  appleTv;

  /// Folder-safe slug used to group exported screenshots by device, e.g.
  /// `android-phone`.
  String get folderSlug => switch (this) {
    DeviceType.iphone => 'iphone',
    DeviceType.ipad => 'ipad',
    DeviceType.mac => 'mac',
    DeviceType.androidPhone => 'android-phone',
    DeviceType.androidTablet => 'android-tablet',
    DeviceType.appleWatch => 'apple-watch',
    DeviceType.appleTv => 'apple-tv',
  };

  String get label => switch (this) {
    DeviceType.iphone => 'iPhone',
    DeviceType.ipad => 'iPad',
    DeviceType.mac => 'Mac',
    DeviceType.androidPhone => 'Android Phone',
    DeviceType.androidTablet => 'Android Tablet',
    DeviceType.appleWatch => 'Apple Watch',
    DeviceType.appleTv => 'Apple TV',
  };

  /// Short tag shown in compact lists, e.g. `[iOS]`.
  String get tag => switch (this) {
    DeviceType.iphone ||
    DeviceType.ipad ||
    DeviceType.appleWatch ||
    DeviceType.appleTv => 'Apple',
    DeviceType.mac => 'Mac',
    DeviceType.androidPhone || DeviceType.androidTablet => 'Android',
  };
}
