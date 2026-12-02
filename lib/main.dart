import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'ui/app.dart';

/// Entry point of Binario.
///
/// The whole widget tree is wrapped in a Riverpod [ProviderScope] so that
/// game state, storage and settings can be exposed as providers later on.
void main() {
  runApp(const ProviderScope(child: BinarioApp()));
}
