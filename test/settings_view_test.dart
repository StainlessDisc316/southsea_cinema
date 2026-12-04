import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/views/settings_view.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  setUp(() {
  SharedPreferencesAsyncPlatform.instance =
      InMemorySharedPreferencesAsync.empty();
});
  testWidgets('SettingsView displays the cinema profile form', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: SettingsView()),
    );

    await tester.pumpAndSettle();
    expect(find.text('My Settings'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(3));
    expect(find.text('Delivery address'), findsOneWidget);
    expect(find.text('Email address'), findsOneWidget);
    expect(find.text('Patron number'), findsOneWidget);
    expect(find.text('Receive news via email'), findsOneWidget);
    expect(find.byType(Switch), findsOneWidget);
    expect(find.text('Save Settings'), findsOneWidget);
  });

  testWidgets('Editing the cinema profile and saving shows confirmation', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: SettingsView()),
    );

    await tester.enterText(
      find.widgetWithText(TextField, 'Delivery address'),
      '123 Pork Road, Dagestan',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Email address'),
      'john.pork@bacon.com',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Patron number'),
      '1234',
    );

    final Finder switchFinder = find.byType(Switch);
    expect(tester.widget<Switch>(switchFinder).value, isFalse);

    await tester.tap(switchFinder);
    await tester.pumpAndSettle();

    expect(tester.widget<Switch>(switchFinder).value, isTrue);

    await tester.tap(find.text('Save Settings'));
    await tester.pumpAndSettle();

    expect(find.text('Settings saved for 1234'), findsOneWidget);
  });
}