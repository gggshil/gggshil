import 'package:flutter/material.dart';
import 'package:mohamed_jishil/widgets/projects_section.dart';
import 'antigravity_reveal.dart';
import '../theme/app_colors.dart';
import 'dart:html' as html;


class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: MediaQuery.of(context).size.height),
      child: Center(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 40),
          color: Colors.transparent,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
          AntigravityReveal(
             direction: AntigravityDirection.right,
             child: CircleAvatar(
              radius: 80,
              backgroundColor: AppColors.primary,
              child: ClipOval(child: Image.asset("assets/images/profile.jpeg",fit: BoxFit.cover,width: 150,height: 150,)),
            ),
          ),
          const SizedBox(height: 20),
          AntigravityReveal(
            direction: AntigravityDirection.left,
            delay: const Duration(milliseconds: 200),
            child: Text(
              'Hi, I’m MOHAMED JISHIL',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),
          ),
          const SizedBox(height: 10),
          AntigravityReveal(
            direction: AntigravityDirection.left,
            delay: const Duration(milliseconds: 400),
            child: Text(
              'Flutter Developer | Dart Programming | State Management',
              style: TextStyle(
                fontSize: 24,
                color: AppColors.text.withOpacity(0.8),
              ),
            ),
          ),
          const SizedBox(height: 30),
          AntigravityReveal(
            style: AntigravityStyle.fadeScale,
            direction: AntigravityDirection.none,
            delay: const Duration(milliseconds: 600),
            child: ElevatedButton(
              onPressed: () {
                html.window.open(
                  "https://drive.google.com/file/d/14sGBVzIhRugMZ6APhjEi7CrxogsPJOcg/view",
                  "_blank",
                );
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
            ),
          ),
        ],
          ),
      ),
    ),
    );
  }
}
