import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_colors.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 40),
      color: Colors.transparent,
      child: Column(
        children: [
          Text(
            'Projects',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ).animate().fade().slideY(),
          const SizedBox(height: 40),
          Wrap(
            spacing: 30,
            runSpacing: 30,
            alignment: WrapAlignment.center,
            children: [
              _ProjectCard(
                title: 'Project 1',
                description: 'A brief description of Project 1.',
                url: 'https://github.com',
              ),
              _ProjectCard(
                title: 'Project 2',
                description: 'A brief description of Project 2.',
                url: 'https://github.com',
              ),
              _ProjectCard(
                title: 'Project 3',
                description: 'A brief description of Project 3.',
                url: 'https://github.com',
              ),
            ].animate(interval: 200.ms).fade().slideY(begin: 0.2, end: 0),
          ),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  final String title;
  final String description;
  final String url;

  const _ProjectCard({required this.title, required this.description, required this.url});

  Future<void> _launchUrl() async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch $uri');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 150,
            color: Colors.white.withOpacity(0.1),
            child: const Center(child: Icon(Icons.image, size: 50, color: AppColors.text)),
          ),
          const SizedBox(height: 15),
          Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.text),
          ),
          const SizedBox(height: 10),
          Text(
            description,
            style: TextStyle(color: AppColors.text.withOpacity(0.7)),
          ),
          const SizedBox(height: 15),
          TextButton(
            onPressed: _launchUrl,
            child: const Text('View Project'),
          ),
        ],
      ),
    );
  }
}
