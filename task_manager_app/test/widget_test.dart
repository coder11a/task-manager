import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:task_manager_app/main.dart';

void main() {
  testWidgets('App basic smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ],
        child: const TaskManagerApp(),
      ),
    );

    // Verify that our app bar title exists.
    expect(find.text('Task Manager'), findsWidgets);

    // Verify that the floating action button for adding a task exists.
    expect(find.byIcon(Icons.add_task), findsOneWidget);
  });
}
