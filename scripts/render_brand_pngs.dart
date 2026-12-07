import 'dart:io';

import 'package:image/image.dart' as img;

/// Renders crisp 1024x1024 PNGs for flutter_launcher_icons & flutter_native_splash
/// directly from Zuno's canonical 5x7 dot-matrix Z coordinates.
void main() {
  Directory('assets/brand').createSync(recursive: true);

  const coords = <(int, int)>[
    (0, 0), (1, 0), (2, 0), (3, 0), (4, 0),
    (4, 1), (3, 2), (2, 3), (1, 4), (0, 5),
    (0, 6), (1, 6), (2, 6), (3, 6), (4, 6),
  ];

  img.Image render({
    img.ColorRgba8? bg,
    required img.ColorRgba8 dot,
    required img.ColorRgba8 accent,
    int size = 1024,
    int padding = 240,
  }) {
    final canvas = img.Image(width: size, height: size, numChannels: 4);
    if (bg != null) {
      img.fill(canvas, color: bg);
    } else {
      img.fill(canvas, color: img.ColorRgba8(0, 0, 0, 0));
    }
    final pitch = (size - padding * 2) / 6.0;
    final gridW = pitch * 4;
    final gridH = pitch * 6;
    final ox = (size - gridW) / 2;
    final oy = (size - gridH) / 2;
    final radius = (pitch * 0.34).round();

    for (final (c, r) in coords) {
      final isAccent = c == 4 && r == 6;
      img.fillCircle(
        canvas,
        x: (ox + c * pitch).round(),
        y: (oy + r * pitch).round(),
        radius: radius,
        color: isAccent ? accent : dot,
        antialias: true,
      );
    }
    return canvas;
  }

  final obsidian = img.ColorRgba8(0x11, 0x12, 0x17, 255);
  final iceGrey = img.ColorRgba8(0xDF, 0xE5, 0xEB, 255);
  final racingRed = img.ColorRgba8(0xEF, 0x23, 0x3C, 255);
  final white = img.ColorRgba8(255, 255, 255, 255);

  File('assets/brand/icon_app.png').writeAsBytesSync(
    img.encodePng(render(bg: obsidian, dot: iceGrey, accent: racingRed)),
  );
  File('assets/brand/icon_foreground.png').writeAsBytesSync(
    img.encodePng(render(dot: iceGrey, accent: racingRed, padding: 310)),
  );
  File('assets/brand/icon_monochrome.png').writeAsBytesSync(
    img.encodePng(render(dot: white, accent: white, padding: 310)),
  );
  File('assets/brand/splash_dark.png').writeAsBytesSync(
    img.encodePng(render(dot: iceGrey, accent: racingRed, size: 768, padding: 210)),
  );
  File('assets/brand/splash_light.png').writeAsBytesSync(
    img.encodePng(render(dot: obsidian, accent: racingRed, size: 768, padding: 210)),
  );

  stdout.writeln('Rendered Zuno brand PNGs in assets/brand/.');
}
