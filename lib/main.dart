import 'package:flutter/material.dart';
import 'pages/demo_shared_widgets_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shared Widgets Demo',
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const DemoSharedWidgetsPage(),
    );
  }
}
