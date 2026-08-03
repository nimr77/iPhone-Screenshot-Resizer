import 'package:nocterm/nocterm.dart';
import 'package:screenshot_resizer_tui/app.dart';
import 'package:screenshot_resizer_tui/core/di/injector.dart';

Future<void> main() async {
  configureDependencies();
  await runApp(const ScreenshotResizerApp());
}
