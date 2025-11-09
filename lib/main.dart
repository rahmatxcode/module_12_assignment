import 'package:flutter/material.dart';
import 'ui.dart';
import 'functionality.dart';
import 'app_theme.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatefulWidget {
  const CalculatorApp({super.key});

  @override
  State<CalculatorApp> createState() => _CalculatorAppState();
}

class _CalculatorAppState extends State<CalculatorApp> {
  bool isDarkMode = false;
  final CalculatorLogic calculator = CalculatorLogic();

  @override
  Widget build(BuildContext context) {
    final lightTheme = AppTheme.getTheme(false);
    final darkTheme = AppTheme.getTheme(true);
    final themeMode = isDarkMode ? ThemeMode.dark : ThemeMode.light;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: themeMode,
      builder: (context, child) {
        final target = themeMode == ThemeMode.dark ? darkTheme : lightTheme;
        return AnimatedTheme(
          data: target,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOut,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: Scaffold(
        appBar: AppBar(centerTitle: true, title: const Text('Calculator')),
        body: CalculatorUI(
          calculator: calculator,
          isDarkMode: isDarkMode,
          onThemeChanged: (bool value) => setState(() => isDarkMode = value),
        ),
      ),
    );
  }
}
