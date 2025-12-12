import 'package:flutter/material.dart';
import 'antigravity_reveal.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../theme/app_colors.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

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
              'My Skills',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),
          ),
          const SizedBox(height: 40),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: [
              AntigravityReveal(style: AntigravityStyle.fadeScale, delay: const Duration(milliseconds: 0), child: _SkillChip(label: 'Flutter', icon: FontAwesomeIcons.flutter)),
              AntigravityReveal(style: AntigravityStyle.fadeScale, delay: const Duration(milliseconds: 100), child: _SkillChip(label: 'Dart', icon: FontAwesomeIcons.code)), // No specific Dart icon in free FA
              AntigravityReveal(style: AntigravityStyle.fadeScale, delay: const Duration(milliseconds: 200), child: _SkillChip(label: 'Firebase', icon: FontAwesomeIcons.fire)),
              AntigravityReveal(style: AntigravityStyle.fadeScale, delay: const Duration(milliseconds: 300), child: _SkillChip(label: 'Python', icon: FontAwesomeIcons.python)),
              AntigravityReveal(style: AntigravityStyle.fadeScale, delay: const Duration(milliseconds: 400), child: _SkillChip(label: 'Git', icon: FontAwesomeIcons.git)),
              AntigravityReveal(style: AntigravityStyle.fadeScale, delay: const Duration(milliseconds: 500), child: _SkillChip(label: 'GitHub', icon: FontAwesomeIcons.github)),
              AntigravityReveal(style: AntigravityStyle.fadeScale, delay: const Duration(milliseconds: 600), child: _SkillChip(label: 'GitLab', icon: FontAwesomeIcons.gitlab)),
            ],
          ),
        ],
      ),
          ),
      ),
    );
  }
}

class _SkillChip extends StatelessWidget {
  final String label;
  final IconData? icon;

  const _SkillChip({required this.label, this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 150,
      child: Chip(
        avatar: icon != null ? Icon(icon, size: 20, color: AppColors.primary) : null,
        label: Center(child: Text(label)),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        backgroundColor: Colors.white.withOpacity(0.1),
        labelStyle: const TextStyle(color: AppColors.text),
        side: const BorderSide(color: AppColors.primary),
      ),
    );
  }
}
