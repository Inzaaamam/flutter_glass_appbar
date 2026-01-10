import 'package:flutter/material.dart';
import 'package:flutter_glass_appbar/flutter_glass_appbar.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('GlassAppBar renders correctly', (WidgetTester tester) async {
    final controller = ScrollController();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          appBar: FlutterGlassAppBar(title: 'Test AppBar', scrollController: controller),
          body: ListView(
            controller: controller,
            children: const [SizedBox(height: 1000)],
          ),
        ),
      ),
    );

    ///  Verify title is visible
    expect(find.text('Test AppBar'), findsOneWidget);
  });
}
