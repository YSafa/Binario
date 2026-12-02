// Synthesises the game's short sound effects as WAV files, recreating the
// Web Audio placeholders of the Figma design (sine pings, a soft thud and a
// three-note chime). Run with: dart run tool/make_sounds.dart
// ignore_for_file: avoid_print
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

const _rate = 44100;

void main() {
  Directory('assets/sounds').createSync(recursive: true);
  final sounds = {
    // Valid move: two quick high sine pings (1320 Hz, then 1760 Hz).
    'move': _mix([_tone(1320, 0.045), _delay(_tone(1760, 0.05), 0.022)]),
    // Rule broken: low triangle thud gliding 180 -> 95 Hz.
    'error': _glide(180, 95, 0.22, triangle: true, peak: 0.8),
    // Win: rising chime 660, 880, 1320 Hz.
    'win': _mix([
      _tone(660, 0.15),
      _delay(_tone(880, 0.18), 0.12),
      _delay(_tone(1320, 0.25), 0.26),
    ]),
    // Button click: short 720 Hz ping.
    'click': _tone(720, 0.04),
  };
  for (final MapEntry(:key, :value) in sounds.entries) {
    final path = 'assets/sounds/$key.wav';
    File(path).writeAsBytesSync(_wav(value));
    print('wrote $path');
  }
}

/// Sine tone with a 5 ms attack and an exponential decay over [seconds].
List<double> _tone(double freq, double seconds) => _glide(freq, freq, seconds);

/// Oscillator gliding from [from] to [to] Hz with the design's envelope.
List<double> _glide(
  double from,
  double to,
  double seconds, {
  bool triangle = false,
  double peak = 1,
}) {
  final n = ((seconds + 0.02) * _rate).round();
  final out = List<double>.filled(n, 0);
  var phase = 0.0;
  for (var i = 0; i < n; i++) {
    final t = i / _rate;
    final f = from * math.pow(to / from, math.min(t / seconds, 1));
    phase += 2 * math.pi * f / _rate;
    final wave = triangle
        ? 2 / math.pi * math.asin(math.sin(phase))
        : math.sin(phase);
    final attack = math.min(t / 0.005, 1.0);
    final decay = math.pow(0.0001, math.min(t / seconds, 1)).toDouble();
    out[i] = wave * peak * attack * decay;
  }
  return out;
}

List<double> _delay(List<double> s, double seconds) => [
  ...List.filled((seconds * _rate).round(), 0.0),
  ...s,
];

List<double> _mix(List<List<double>> parts) {
  final n = parts.map((p) => p.length).reduce(math.max);
  final out = List<double>.filled(n, 0);
  for (final p in parts) {
    for (var i = 0; i < p.length; i++) {
      out[i] += p[i];
    }
  }
  final peak = out.map((v) => v.abs()).reduce(math.max);
  return peak > 1 ? [for (final v in out) v / peak] : out;
}

/// 16-bit mono PCM WAV at 70 % of full scale.
Uint8List _wav(List<double> samples) {
  final data = ByteData(samples.length * 2);
  for (var i = 0; i < samples.length; i++) {
    data.setInt16(i * 2, (samples[i] * 0.7 * 32767).round(), Endian.little);
  }
  final header = ByteData(44)
    ..setUint32(0, 0x52494646) // RIFF
    ..setUint32(4, 36 + data.lengthInBytes, Endian.little)
    ..setUint32(8, 0x57415645) // WAVE
    ..setUint32(12, 0x666d7420) // fmt
    ..setUint32(16, 16, Endian.little)
    ..setUint16(20, 1, Endian.little) // PCM
    ..setUint16(22, 1, Endian.little) // mono
    ..setUint32(24, _rate, Endian.little)
    ..setUint32(28, _rate * 2, Endian.little)
    ..setUint16(32, 2, Endian.little)
    ..setUint16(34, 16, Endian.little)
    ..setUint32(36, 0x64617461) // data
    ..setUint32(40, data.lengthInBytes, Endian.little);
  return (BytesBuilder()
        ..add(header.buffer.asUint8List())
        ..add(data.buffer.asUint8List()))
      .takeBytes();
}
