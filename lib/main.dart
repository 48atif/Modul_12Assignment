import 'package:flutter/material.dart';
import 'home.dart';
import 'theme_manager.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDark = false;

  void toggleTheme() {
    setState(() {
      isDark = !isDark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      debugShowCheckedModeBanner: false,
      theme: isDark ? ThemeManager.darkTheme : ThemeManager.lightTheme,
      home: HomePage(toggleTheme: toggleTheme, isDark: isDark),
    );
  }
}
