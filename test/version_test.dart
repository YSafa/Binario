import 'dart:io';

import 'package:binario/version.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final pubspec = File('pubspec.yaml').readAsStringSync();
  final match = RegExp(
    r'^version:\s*(\d+\.\d+\.\d+)\+(\d+)',
    multiLine: true,
  ).firstMatch(pubspec)!;

  test('appVersion matches pubspec.yaml', () {
    expect(appVersion, match.group(1));
  });

  test('the changelog has an entry for the current version', () {
    final changelog = File('CHANGELOG.md').readAsStringSync();
    expect(changelog, contains('## $appVersion '));
  });
}
