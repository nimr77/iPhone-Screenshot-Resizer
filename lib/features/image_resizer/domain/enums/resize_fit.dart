/// How a source screenshot is fit into the target canvas size.
enum ResizeFit {
  /// Scale down/up to fit entirely inside the target, padding with the
  /// background color (or mockup) where needed. Never crops.
  contain,

  /// Scale to fully cover the target, cropping any overflow.
  cover;

  String get description => this == ResizeFit.contain
      ? 'Keeps the whole screenshot visible. Adds padding if aspect ratios differ.'
      : 'Fills the entire canvas. Crops the edges if aspect ratios differ.';

  String get label => this == ResizeFit.contain
      ? 'Contain (fit, may pad)'
      : 'Cover (fill, may crop)';
}
