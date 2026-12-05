import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Runs before every test file: the test "phone" speaks Turkish, so the
/// widget tests find the game's Turkish texts. Tests of other languages set
/// their own locale or language setting.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() {
    binding.platformDispatcher.localesTestValue = const [Locale('tr', 'TR')];
    binding.platformDispatcher.localeTestValue = const Locale('tr', 'TR');
  });
  await testMain();
}
