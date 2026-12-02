// Draws the Binario app icon (a sun and a moon on a cream tile) without any
// image library and writes it to the Android mipmaps and the Windows .ico.
// Run with: dart run tool/make_icon.dart
// ignore_for_file: avoid_print
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

const _background = 0xFFFFF4E0;
const _sun = 0xFFF5A623;
const _sunRim = 0xFFE08A00;
const _moon = 0xFF4A6CF7;
const _moonRim = 0xFF2F4FD6;

void main() {
  const android = {
    'mdpi': 48,
    'hdpi': 72,
    'xhdpi': 96,
    'xxhdpi': 144,
    'xxxhdpi': 192,
  };
  for (final MapEntry(:key, :value) in android.entries) {
    final path = 'android/app/src/main/res/mipmap-$key/ic_launcher.png';
    File(path).writeAsBytesSync(_png(value, _render(value)));
    print('wrote $path');
  }
  final ico = _ico([for (final s in [16, 32, 48, 256]) _png(s, _render(s))],
      [16, 32, 48, 256]);
  File('windows/runner/resources/app_icon.ico').writeAsBytesSync(ico);
  print('wrote windows/runner/resources/app_icon.ico');
  File('store/icon-512.png').createSync(recursive: true);
  File('store/icon-512.png').writeAsBytesSync(_png(512, _render(512)));
  print('wrote store/icon-512.png');
}

/// Colour (ARGB) of the icon at unit coordinates (x, y) in [0, 1].
int _colorAt(double x, double y) {
  // Rounded tile.
  const r = 0.22;
  final cx = x.clamp(r, 1 - r), cy = y.clamp(r, 1 - r);
  if (_dist(x, y, cx, cy) > r) return 0;

  // Sun (top left).
  const sx = 0.36, sy = 0.37, sr = 0.19;
  final ds = _dist(x, y, sx, sy);
  if (ds <= sr) return ds > sr * 0.86 ? _sunRim : _sun;

  // Moon (bottom right): disc minus a shifted disc.
  const mx = 0.64, my = 0.63, mr = 0.19;
  const bx = mx + mr * 0.55, by = my - mr * 0.35, br = mr * 0.85;
  final dm = _dist(x, y, mx, my), db = _dist(x, y, bx, by);
  if (dm <= mr && db > br) {
    final edge = math.min(mr - dm, db - br);
    return edge < mr * 0.1 ? _moonRim : _moon;
  }
  return _background;
}

double _dist(double x1, double y1, double x2, double y2) =>
    math.sqrt((x1 - x2) * (x1 - x2) + (y1 - y2) * (y1 - y2));

/// Renders a [size]x[size] RGBA image with 4x4 supersampling.
Uint8List _render(int size) {
  const n = 4;
  final out = Uint8List(size * size * 4);
  for (var py = 0; py < size; py++) {
    for (var px = 0; px < size; px++) {
      var a = 0.0, r = 0.0, g = 0.0, b = 0.0;
      for (var sy = 0; sy < n; sy++) {
        for (var sx = 0; sx < n; sx++) {
          final c = _colorAt((px + (sx + 0.5) / n) / size,
              (py + (sy + 0.5) / n) / size);
          final ca = (c >>> 24) / 255;
          a += ca;
          r += ((c >> 16) & 0xFF) * ca;
          g += ((c >> 8) & 0xFF) * ca;
          b += (c & 0xFF) * ca;
        }
      }
      final i = (py * size + px) * 4;
      if (a > 0) {
        out[i] = (r / a).round();
        out[i + 1] = (g / a).round();
        out[i + 2] = (b / a).round();
      }
      out[i + 3] = (a / (n * n) * 255).round();
    }
  }
  return out;
}

/// Encodes RGBA pixels as a PNG file.
Uint8List _png(int size, Uint8List rgba) {
  final raw = BytesBuilder();
  for (var y = 0; y < size; y++) {
    raw.addByte(0); // filter: none
    raw.add(rgba.sublist(y * size * 4, (y + 1) * size * 4));
  }
  final ihdr = ByteData(13)
    ..setUint32(0, size)
    ..setUint32(4, size)
    ..setUint8(8, 8) // bit depth
    ..setUint8(9, 6) // RGBA
    ..setUint8(10, 0)
    ..setUint8(11, 0)
    ..setUint8(12, 0);
  return (BytesBuilder()
        ..add([0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A])
        ..add(_chunk('IHDR', ihdr.buffer.asUint8List()))
        ..add(_chunk('IDAT', ZLibCodec(level: 9).encode(raw.takeBytes())))
        ..add(_chunk('IEND', const [])))
      .takeBytes();
}

List<int> _chunk(String type, List<int> data) {
  final typeBytes = type.codeUnits;
  final header = ByteData(4)..setUint32(0, data.length);
  final crc = ByteData(4)..setUint32(0, _crc32([...typeBytes, ...data]));
  return [
    ...header.buffer.asUint8List(),
    ...typeBytes,
    ...data,
    ...crc.buffer.asUint8List(),
  ];
}

int _crc32(List<int> bytes) {
  var crc = 0xFFFFFFFF;
  for (final byte in bytes) {
    crc ^= byte;
    for (var k = 0; k < 8; k++) {
      crc = (crc & 1) != 0 ? (crc >>> 1) ^ 0xEDB88320 : crc >>> 1;
    }
  }
  return crc ^ 0xFFFFFFFF;
}

/// Packs PNG images into an .ico file (PNG entries, supported since Vista).
Uint8List _ico(List<Uint8List> pngs, List<int> sizes) {
  final header = ByteData(6)
    ..setUint16(0, 0, Endian.little)
    ..setUint16(2, 1, Endian.little)
    ..setUint16(4, pngs.length, Endian.little);
  final out = BytesBuilder()..add(header.buffer.asUint8List());
  var offset = 6 + 16 * pngs.length;
  for (var i = 0; i < pngs.length; i++) {
    final s = sizes[i] >= 256 ? 0 : sizes[i];
    final entry = ByteData(16)
      ..setUint8(0, s)
      ..setUint8(1, s)
      ..setUint8(2, 0)
      ..setUint8(3, 0)
      ..setUint16(4, 1, Endian.little)
      ..setUint16(6, 32, Endian.little)
      ..setUint32(8, pngs[i].length, Endian.little)
      ..setUint32(12, offset, Endian.little);
    out.add(entry.buffer.asUint8List());
    offset += pngs[i].length;
  }
  for (final p in pngs) {
    out.add(p);
  }
  return out.takeBytes();
}
