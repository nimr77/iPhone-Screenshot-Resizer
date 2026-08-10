/// Whether the fit mode & mockup style apply to every selected device the
/// same way, or are configured individually per device type.
enum ConfigMode {
  /// One fit mode + mockup style is used for every selected device type.
  single,

  /// Each selected device type gets its own fit mode + mockup style.
  perDevice;

  String get description => switch (this) {
    ConfigMode.single =>
      'Apply the same fit mode and mockup style to every selected device.',
    ConfigMode.perDevice =>
      'Choose a fit mode and mockup style for each selected device, one at a time.',
  };

  String get label => switch (this) {
    ConfigMode.single => 'One config for all devices',
    ConfigMode.perDevice => 'Configure each device separately',
  };
}
