import 'package:flutter_test/flutter_test.dart';
import 'package:mendora/app.dart';

void main() {
  testWidgets('Mendora app renders navigation destinations', (tester) async {
    await tester.pumpWidget(const MendoraApp());

    expect(find.text('Mendora'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Guides'), findsOneWidget);
    expect(find.text('Tracker'), findsOneWidget);
  });
}
