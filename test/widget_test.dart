 import 'package:flutter_test/flutter_test.dart';
import 'package:herbe_a_poux/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const HerbeAPoux());
  });
}
