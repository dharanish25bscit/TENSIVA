import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tensiva/app.dart';
import 'package:tensiva/data/tenses_data.dart';
import 'package:tensiva/providers/app_state_provider.dart';

void main() {
  testWidgets('Tensiva renders home dashboard and navigates tabs', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final state = AppStateProvider();
    await state.load();

    await tester.pumpWidget(
      ChangeNotifierProvider<AppStateProvider>.value(
        value: state,
        child: const TensivaApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Tensiva'), findsOneWidget);
    expect(find.text('Tense Groups'), findsOneWidget);
    expect(kTenses.length, 12);

    await tester.tap(find.text('Reference'));
    await tester.pumpAndSettle();
    expect(find.text('Quick Reference'), findsOneWidget);

    await tester.tap(find.text('Lessons'));
    await tester.pumpAndSettle();
    expect(find.text('Simple Present'), findsOneWidget);
  });
}
