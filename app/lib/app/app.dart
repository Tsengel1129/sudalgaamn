import 'package:flutter/material.dart';
import 'package:app/app/main_shell.dart';

class SudalgaamnApp extends StatelessWidget {
  const SudalgaamnApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryYellow = Color(0xFFFFC107);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sudalgaamn',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryYellow,
          brightness: Brightness.light,
        ).copyWith(
          primary: primaryYellow,
          onPrimary: Colors.black87,
          secondary: Colors.grey,
          onSecondary: Colors.white,
          surface: Colors.white,
          onSurface: Colors.grey.shade800,
          surfaceContainerHighest: Colors.white,
        ),
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      home: const MainShell(),
    );
  }
}
