import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const TaskFlowApp());
}


class TaskFlowApp extends StatelessWidget {
  const TaskFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TaskFlow',

      theme: ThemeData(
        useMaterial3: true,

        // ==========================
        // WARNA UTAMA (SAGE GREEN)
        // ==========================
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7A9E7E),
        ),

        // Background aplikasi
        scaffoldBackgroundColor: const Color(0xFFF7FAF7),

        // AppBar
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF7A9E7E),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),

        // Card
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 3,
          margin: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),

        // Tombol Elevated
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF7A9E7E),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),

        // Floating Action Button
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF7A9E7E),
          foregroundColor: Colors.white,
        ),

        // Input Field
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: Color(0xFFD8E4D7),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: Color(0xFF7A9E7E),
              width: 2,
            ),
          ),
        ),
      ),

      home: const HomePage(),
    );
  }
}