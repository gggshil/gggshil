import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'antigravity_reveal.dart';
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
    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: MediaQuery.of(context).size.height),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          color: Colors.transparent,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
          AntigravityReveal(
             direction: AntigravityDirection.left,
             child: Text(
              'Get In Touch',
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
             child: Text(
              'Feel free to know more about me ?  contact me!',
              style: TextStyle(fontSize: 18, color: AppColors.text.withOpacity(0.8)),
            ),
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AntigravityReveal(
                 direction: AntigravityDirection.bottom,
                 delay: const Duration(milliseconds: 400),
                 child: ElevatedButton.icon(
                  onPressed: () => _launchUrl('mailto:jishiljl@gmail.com'),
                  icon: const Icon(Icons.email),
                  label: const Text('Email Me'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  ),
                ),
              ),
              const SizedBox(width: 20),
              AntigravityReveal(
                 direction: AntigravityDirection.bottom,
                 delay: const Duration(milliseconds: 500),
                 child: ElevatedButton.icon(
                  onPressed: () => _launchUrl('https://www.linkedin.com/in/mohamed-jishil-0250b5255/'),
                  icon: const Icon(Icons.link),
                  label: const Text('LinkedIn'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
          ),
      ),
    );
  }
}
