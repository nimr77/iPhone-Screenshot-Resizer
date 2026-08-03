/// Visual presentation style applied around the resized screenshot.
enum MockupStyle {
  /// Just the resized screenshot on a solid background - closest to the
  /// original Python script's behaviour.
  plain,

  /// Adds a rounded device-like bezel frame with a notch/camera dot.
  framed,

  /// Adds a soft drop shadow behind the screenshot.
  shadow,

  /// Fills the canvas with a vertical gradient background.
  gradient;

  String get description => switch (this) {
    MockupStyle.plain => 'Clean canvas, no decoration. Fastest to generate.',
    MockupStyle.framed =>
      'Rounded bezel border with a camera notch, like a device mockup.',
    MockupStyle.shadow => 'Soft drop shadow behind the screenshot for depth.',
    MockupStyle.gradient =>
      'Smooth two-tone gradient background behind the screenshot.',
  };

  String get label => switch (this) {
    MockupStyle.plain => 'Plain',
    MockupStyle.framed => 'Device Frame',
    MockupStyle.shadow => 'Drop Shadow',
    MockupStyle.gradient => 'Gradient Background',
  };
}
