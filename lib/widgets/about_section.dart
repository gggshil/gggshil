import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_colors.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 40),
      color: Colors.transparent, // Transparent to show animated background
      child: Column(
        children: [
          Text(
            'About Me',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ).animate().fade().slideY(begin: -0.2, end: 0),
          const SizedBox(height: 20),
          SizedBox(
            width: 800,
            child: Text(
              'I am a Flutter developer with hands-on experience building mobile applications using clean architecture, Provider-based state management, and modern UI/UX practices. I have experience working with REST APIs, shared preferences, responsive UI, Firebase integration, and developing applications following MVVM architecture. I enjoy solving real-world problems through scalable and maintainable code, and I’m continuously expanding my skills through real projects and learning new technologies....',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                color: AppColors.text.withOpacity(0.8),
                height: 1.5,
              ),
            ),
          ).animate().fade(delay: 300.ms).slideY(begin: 0.2, end: 0),
        ],
      ),
    );
  }
}
