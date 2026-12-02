import 'package:binario/ui/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// Smoke test: the app boots inside a ProviderScope and shows its title.
void main() {
  testWidgets('App starts and shows the Celestial Grid title', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: BinarioApp()));

    expect(find.text('CELESTIAL GRID'), findsOneWidget);
  });
}
