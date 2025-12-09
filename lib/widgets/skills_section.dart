import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_colors.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 40),
      color: Colors.transparent,
      child: Column(
        children: [
          Text(
            'My Skills',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ).animate().fade().slideX(),
          const SizedBox(height: 40),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: [
              _SkillChip(label: 'Flutter'),
              _SkillChip(label: 'Dart'),
              _SkillChip(label: 'Firebase'),
              _SkillChip(label: 'Python'),
              _SkillChip(label: 'Git'),
              _SkillChip(label: 'GitHub'),
                            _SkillChip(label: 'GitLab'),

            ].animate(interval: 100.ms).fade().scale(),
          ),
        ],
      ),
    );
  }
}

class _SkillChip extends StatelessWidget {
  final String label;

  const _SkillChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      backgroundColor: Colors.white.withOpacity(0.1),
      labelStyle: const TextStyle(color: AppColors.text),
      side: const BorderSide(color: AppColors.primary),
    );
  }
}
