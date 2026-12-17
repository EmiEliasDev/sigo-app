import 'package:flutter_test/flutter_test.dart';
import 'package:sigo/app.dart';
import 'package:sigo/theme/sigo_theme.dart';

void main() {
  testWidgets('renders the welcome screen', (tester) async {
    await tester.pumpWidget(const SigoApp());

    expect(find.text(SigoCopy.wordmark), findsOneWidget);
    expect(find.text(SigoCopy.continueLabel), findsOneWidget);
  });
}
