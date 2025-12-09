import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_colors.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch $uri');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 40),
      color: Colors.transparent,
      child: Column(
        children: [
          Text(
            'Get In Touch',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ).animate().fade().scale(),
          const SizedBox(height: 20),
          Text(
            'Feel free to know more about me ?  contact me!',
            style: TextStyle(fontSize: 18, color: AppColors.text.withOpacity(0.8)),
          ).animate().fade(delay: 200.ms),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: () => _launchUrl('mailto:jishiljl@gmail.com'),
                icon: const Icon(Icons.email),
                label: const Text('Email Me'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                ),
              ),
              const SizedBox(width: 20),
              ElevatedButton.icon(
                onPressed: () => _launchUrl('https://www.linkedin.com/in/mohamed-jishil-0250b5255/'),
                icon: const Icon(Icons.link),
                label: const Text('LinkedIn'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                ),
              ),
            ].animate(interval: 100.ms).fade().slideY(begin: 0.5, end: 0),
          ),
        ],
      ),
    );
  }
}
