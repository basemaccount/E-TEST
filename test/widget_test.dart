
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/main.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('Appbar title smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => ThemeProvider(),
        child: const WasteRecognitionApp(),
      ),
    );

    // Verify that our app has a title.
    expect(find.text('Waste Scanner'), findsOneWidget);
  });
}
