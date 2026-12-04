
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roadbot/app.dart';

void main() {
  testWidgets('RoadBot app starts successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const RoadBotApp());

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
