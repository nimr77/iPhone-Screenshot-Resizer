/// Encoding used when writing resized screenshots to disk.
enum OutputImageFormat {
  png,
  jpg;

  String get extension => this == OutputImageFormat.png ? 'png' : 'jpg';

  String get label =>
      this == OutputImageFormat.png ? 'PNG (lossless)' : 'JPG (smaller files)';
}
