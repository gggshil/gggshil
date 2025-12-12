import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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
        textTheme: GoogleFonts.outfitTextTheme(
          Theme.of(context).textTheme,
        ).copyWith(
          displayLarge: GoogleFonts.outfit(
            color: AppColors.text,
            fontWeight: FontWeight.bold,
          ),
          bodyMedium: GoogleFonts.outfit(
            color: AppColors.text,
            fontWeight: FontWeight.w500, // Slightly bolder for "somemore bold"
          ),
          bodyLarge: GoogleFonts.outfit(
            color: AppColors.text,
            fontWeight: FontWeight.w600,
          ),
          titleLarge: GoogleFonts.outfit(
            color: AppColors.text,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary, brightness: Brightness.dark),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.transparent,
        textTheme: GoogleFonts.outfitTextTheme(
          Theme.of(context).textTheme,
        ).apply(bodyColor: AppColors.text, displayColor: AppColors.text).copyWith(
             displayLarge: GoogleFonts.outfit(
            color: AppColors.text,
            fontWeight: FontWeight.bold,
          ),
          bodyMedium: GoogleFonts.outfit(
            color: AppColors.text,
            fontWeight: FontWeight.w500,
          ),
          bodyLarge: GoogleFonts.outfit(
            color: AppColors.text,
            fontWeight: FontWeight.w600,
          ),
           titleLarge: GoogleFonts.outfit(
            color: AppColors.text,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}
