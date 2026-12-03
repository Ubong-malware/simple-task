import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:simple_task/main.dart';

void main() {
  testWidgets('Home shows the app name and the empty message', (tester) async {
    await tester.pumpWidget(const SimpleTaskApp());

    expect(find.text('SimpleTask'), findsOneWidget);
    expect(find.text('No tasks here.'), findsOneWidget);
  });

  testWidgets('Done with an empty title shows an error and adds nothing', (tester) async {
    await tester.pumpWidget(const SimpleTaskApp());
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Done'));
    await tester.tap(find.text('Done'));
    await tester.pump();

    expect(find.text('Title cannot be empty'), findsOneWidget);
    expect(find.text('New Task'), findsWidgets); // still on the New Task screen
  });

  testWidgets('Adding a task shows it on Home; long-press then Delete removes it', (tester) async {
    await tester.pumpWidget(const SimpleTaskApp());
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).first, 'Finish Lab 5');
    await tester.ensureVisible(find.text('Done'));
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    expect(find.text('Finish Lab 5'), findsOneWidget);
    expect(find.text('No tasks here.'), findsNothing);

    await tester.longPress(find.text('Finish Lab 5'));
    await tester.pumpAndSettle();
    expect(find.text('Delete task?'), findsOneWidget);

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('No tasks here.'), findsOneWidget);
  });
}
