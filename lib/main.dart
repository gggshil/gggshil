import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'pages/home_page.dart';
import 'theme/theme_provider.dart';
import 'theme/app_colors.dart';
import 'dart:ui' as ui;
import 'dart:html' as html;



void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      title: 'MOHAMED JISHIL',
      debugShowCheckedModeBanner: false,
      themeMode: themeProvider.themeMode,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary, brightness: Brightness.dark),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.transparent, // AnimatedBackground handles this
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: AppColors.text),
          bodyLarge: TextStyle(color: AppColors.text),
          titleLarge: TextStyle(color: AppColors.text),
        ),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary, brightness: Brightness.dark),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.transparent,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: AppColors.text),
          bodyLarge: TextStyle(color: AppColors.text),
          titleLarge: TextStyle(color: AppColors.text),
        ),
      ),
      home: const HomePage(),
    );
  }
}
