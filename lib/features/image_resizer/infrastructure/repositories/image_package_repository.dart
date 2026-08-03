import 'dart:io';

import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;

import '../../../device_catalog/domain/models/device_preset.dart';
import '../../domain/enums/mockup_style.dart';
import '../../domain/enums/output_image_format.dart';
import '../../domain/enums/resize_fit.dart';
import '../../domain/models/image_asset.dart';
import '../../domain/models/resize_outcome.dart';
import '../../domain/repositories/image_repository.dart';

/// [ImageRepository] backed by the `image` package: decodes the source
/// screenshot, resizes/crops it to fit the target canvas, then draws the
/// requested mockup decoration around it before re-encoding to disk.
class ImagePackageRepository implements ImageRepository {
  @override
  Future<ResizeOutcome> resize({
    required ImageAsset source,
    required DevicePreset target,
    required ResizeFit fitMode,
    required MockupStyle mockupStyle,
    required OutputImageFormat outputFormat,
    required String outputFolder,
  }) async {
    try {
      final bytes = await File(source.path).readAsBytes();
      final decoded = img.decodeImage(bytes);
      if (decoded == null) {
        return ResizeOutcome(
          sourceFileName: source.fileName,
          target: target,
          success: false,
          errorMessage: 'Unsupported or corrupt image format.',
        );
      }

      final canvas = _render(
        source: decoded,
        width: target.width,
        height: target.height,
        fitMode: fitMode,
        mockupStyle: mockupStyle,
      );

      final baseName = p.basenameWithoutExtension(source.fileName);
      final outFileName =
          '${baseName}_${target.width}x${target.height}.${outputFormat.extension}';
      final outPath = p.join(outputFolder, outFileName);

      final encoded = outputFormat == OutputImageFormat.png
          ? img.encodePng(canvas)
          : img.encodeJpg(canvas, quality: 92);

      await File(outPath).writeAsBytes(encoded, flush: true);

      return ResizeOutcome(
        sourceFileName: source.fileName,
        target: target,
        success: true,
        outputPath: outPath,
      );
    } catch (e) {
      return ResizeOutcome(
        sourceFileName: source.fileName,
        target: target,
        success: false,
        errorMessage: e.toString(),
      );
    }
  }

  void _drawFrame(img.Image canvas, int x, int y, int width, int height) {
    const thickness = 10;
    img.drawRect(
      canvas,
      x1: x - thickness,
      y1: y - thickness,
      x2: x + width + thickness,
      y2: y + height + thickness,
      color: img.ColorRgb8(30, 30, 34),
      thickness: thickness,
      radius: 30,
    );

    img.fillCircle(
      canvas,
      x: x + width ~/ 2,
      y: y - (thickness ~/ 2) - 2,
      radius: 6,
      color: img.ColorRgb8(10, 10, 12),
    );
  }

  void _drawShadow(img.Image canvas, int x, int y, int width, int height) {
    const offset = 14;
    final shadowColor = img.ColorRgba8(0, 0, 0, 90);
    img.fillRect(
      canvas,
      x1: x + offset,
      y1: y + offset,
      x2: x + width + offset,
      y2: y + height + offset,
      color: shadowColor,
      radius: 28,
    );
  }

  img.Image _fitImage(
    img.Image source,
    int targetWidth,
    int targetHeight,
    ResizeFit fitMode,
  ) {
    final srcAspect = source.width / source.height;
    final targetAspect = targetWidth / targetHeight;

    final matchWidth = fitMode == ResizeFit.contain
        ? srcAspect >= targetAspect
        : srcAspect < targetAspect;

    final int resizeWidth;
    final int resizeHeight;
    if (matchWidth) {
      resizeWidth = targetWidth;
      resizeHeight = (targetWidth / srcAspect).round();
    } else {
      resizeHeight = targetHeight;
      resizeWidth = (targetHeight * srcAspect).round();
    }

    final resized = img.copyResize(
      source,
      width: resizeWidth,
      height: resizeHeight,
      interpolation: img.Interpolation.cubic,
    );

    if (fitMode == ResizeFit.contain) {
      return resized;
    }

    final cropX = ((resized.width - targetWidth) / 2).round().clamp(
      0,
      resized.width - targetWidth,
    );
    final cropY = ((resized.height - targetHeight) / 2).round().clamp(
      0,
      resized.height - targetHeight,
    );
    return img.copyCrop(
      resized,
      x: cropX,
      y: cropY,
      width: targetWidth,
      height: targetHeight,
    );
  }

  void _paintBackground(img.Image canvas, MockupStyle style) {
    if (style == MockupStyle.gradient) {
      final top = img.ColorRgb8(76, 63, 158);
      final bottom = img.ColorRgb8(18, 16, 38);
      for (var y = 0; y < canvas.height; y++) {
        final t = canvas.height <= 1 ? 0.0 : y / (canvas.height - 1);
        final r = (top.r + (bottom.r - top.r) * t).round();
        final g = (top.g + (bottom.g - top.g) * t).round();
        final b = (top.b + (bottom.b - top.b) * t).round();
        img.fillRect(
          canvas,
          x1: 0,
          y1: y,
          x2: canvas.width - 1,
          y2: y,
          color: img.ColorRgb8(r, g, b),
        );
      }
      return;
    }

    img.fillRect(
      canvas,
      x1: 0,
      y1: 0,
      x2: canvas.width - 1,
      y2: canvas.height - 1,
      color: img.ColorRgb8(255, 255, 255),
    );
  }

  img.Image _render({
    required img.Image source,
    required int width,
    required int height,
    required ResizeFit fitMode,
    required MockupStyle mockupStyle,
  }) {
    // Reserve breathing room around the screenshot for styles that draw
    // decoration outside of its bounds (frame border / drop shadow).
    final inset = switch (mockupStyle) {
      MockupStyle.plain => 0,
      MockupStyle.framed => (width * 0.035).round(),
      MockupStyle.shadow => (width * 0.05).round(),
      MockupStyle.gradient => (width * 0.04).round(),
    };

    final innerWidth = (width - inset * 2).clamp(1, width);
    final innerHeight = (height - inset * 2).clamp(1, height);

    final canvas = img.Image(width: width, height: height, numChannels: 4);
    _paintBackground(canvas, mockupStyle);

    final fitted = _fitImage(source, innerWidth, innerHeight, fitMode);

    final dstX = inset + ((innerWidth - fitted.width) / 2).round();
    final dstY = inset + ((innerHeight - fitted.height) / 2).round();

    if (mockupStyle == MockupStyle.shadow) {
      _drawShadow(canvas, dstX, dstY, fitted.width, fitted.height);
    }

    img.compositeImage(canvas, fitted, dstX: dstX, dstY: dstY);

    if (mockupStyle == MockupStyle.framed) {
      _drawFrame(canvas, dstX, dstY, fitted.width, fitted.height);
    }

    return canvas;
  }
}
