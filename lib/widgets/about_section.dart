import 'package:flutter/material.dart';
import 'antigravity_reveal.dart';
import '../theme/app_colors.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: MediaQuery.of(context).size.height),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          color: Colors.transparent, // Transparent to show animated background
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
          AntigravityReveal(
            direction: AntigravityDirection.left,
            child: Text(
              'About Me',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),
          ),
          const SizedBox(height: 20),
          AntigravityReveal(
             direction: AntigravityDirection.left,
             delay: const Duration(milliseconds: 200),
             child: Padding(
               padding: const EdgeInsets.only(left: 30.0,right: 30),
               child: SizedBox(
                width: double.infinity,
                child: Text(
                  'I am a Flutter developer with hands-on experience building mobile applications using clean architecture, Provider-based state management, and modern UI/UX practices. I have experience working with REST APIs, shared preferences, responsive UI, Firebase integration, and developing applications following MVVM architecture. I enjoy solving real-world problems through scalable and maintainable code, and I’m continuously expanding my skills through real projects and learning new technologies....',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    color: AppColors.text.withOpacity(0.8),
                    height: 1.5,
                  ),
                ),
                           ),
             ),
          ),
        ],
      ),
          ),
      ),
    );
  }
}
