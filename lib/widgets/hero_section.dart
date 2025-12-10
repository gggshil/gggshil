import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:mohamed_jishil/widgets/projects_section.dart';
import '../theme/app_colors.dart';
import 'dart:html' as html;


class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 40),
      color: Colors.transparent,
      child: Column(
        children: [
          CircleAvatar(
            radius: 80,
            backgroundColor: AppColors.primary,
            child:ClipOval(child: Image.asset("assets/images/profile.jpeg",fit: BoxFit.cover,width: 150,height: 150,)),
          ).animate().fade(duration: 500.ms).scale(delay: 500.ms),
          const SizedBox(height: 20),
          Text(
            'Hi, I’m MOHAMED JISHIL',
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ).animate().fade(delay: 300.ms).slideY(begin: 0.3, end: 0),
          //  Align(
          //   alignment: .topRight,
          //    child: Text(
          //     '-- Take a look at my work',
          //     style: TextStyle(
          //       fontSize: 14,
          //       fontWeight: FontWeight.bold,
          //       color: AppColors.textHover,
          //     ),
          //              ).animate().fade(delay: 300.ms).slideY(begin: 0.3, end: 0),
          //  ),
          const SizedBox(height: 10),
          Text(
            'Flutter Developer | Dart Programming | State Management',
            style: TextStyle(
              fontSize: 24,
              color: AppColors.text.withOpacity(0.8),
            ),
          ).animate().fade(delay: 500.ms).slideY(begin: 0.3, end: 0),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {
html.window.open(
      "https://drive.google.com/file/d/14sGBVzIhRugMZ6APhjEi7CrxogsPJOcg/view",
      "_blank",
    );              // html.window.open("https://drive.google.com/drive/u/0/my-drive", "MOHAMED_JISHIL_FLUTTER.pdf");
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.buttonText,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('RESUME'),
          ).animate().fade(delay: 700.ms).scale(),
        ],
      ),
    );
  }
}
