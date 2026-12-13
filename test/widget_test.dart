import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tamayo_mobprogay2627/screens/newsfeed_screen.dart';

void main() {
  testWidgets('NewsFeed screen displays successfully',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: NewsFeedScreen(),
        ),
      ),
    );

    expect(find.text("What's on your mind?"), findsOneWidget);
    expect(find.text('Missy Mikaela'), findsWidgets);

    await tester.scrollUntilVisible(
      find.text('Maria Santos'),
      300,
      scrollable: find.byType(Scrollable).first,
    );

    expect(find.text('Maria Santos'), findsOneWidget);
  });
}
