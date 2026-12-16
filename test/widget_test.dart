import 'package:flutter_test/flutter_test.dart';
import 'package:nime_id/app.dart';

void main() {
  testWidgets('NimeID app renders', (tester) async {
    await tester.pumpWidget(const NimeIdApp());
    expect(find.text('NimeID'), findsOneWidget);
  });
}
