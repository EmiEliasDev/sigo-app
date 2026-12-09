import 'package:flutter_test/flutter_test.dart';
import 'package:sigo/app.dart';

void main() {
  testWidgets('renders the home page', (tester) async {
    await tester.pumpWidget(const SigoApp());

    expect(find.text('Home'), findsOneWidget);
  });
}
