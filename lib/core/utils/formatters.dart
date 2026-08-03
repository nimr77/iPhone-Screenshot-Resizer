/// Small, dependency-free formatting helpers shared across features.
abstract final class Formatters {
  static String dimensions(int width, int height) => '$width × $height';

  static String fileSize(int bytes) {
    const units = ['B', 'KB', 'MB', 'GB'];
    var size = bytes.toDouble();
    var unitIndex = 0;
    while (size >= 1024 && unitIndex < units.length - 1) {
      size /= 1024;
      unitIndex++;
    }
    final formatted = unitIndex == 0
        ? size.toStringAsFixed(0)
        : size.toStringAsFixed(1);
    return '$formatted ${units[unitIndex]}';
  }

  static String percentage(double fraction) =>
      '${(fraction * 100).clamp(0, 100).toStringAsFixed(0)}%';
}
