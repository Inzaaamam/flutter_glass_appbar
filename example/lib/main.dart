import 'package:flutter/material.dart';
import 'package:flutter_glass_appbar/flutter_glass_appbar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ScrollController();

    return MaterialApp(
      home: Scaffold(
        appBar: FlutterGlassAppBar(title: 'Glass AppBar', scrollController: controller),
        body: ListView.builder(
          controller: controller,
          itemCount: 50,
          itemBuilder: (_, i) => ListTile(title: Text('Item $i')),
        ),
      ),
    );
  }
}
