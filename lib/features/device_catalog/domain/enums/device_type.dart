/// Broad category of physical device a screenshot resolution targets.
enum DeviceType {
  iphone,
  ipad,
  mac,
  androidPhone,
  androidTablet,
  appleWatch,
  appleTv;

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
