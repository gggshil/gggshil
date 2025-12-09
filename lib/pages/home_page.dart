import 'package:flutter/material.dart';
import '../widgets/header.dart';
import '../widgets/footer.dart';
import '../widgets/hero_section.dart';
import '../widgets/about_section.dart';
import '../widgets/skills_section.dart';
import '../widgets/projects_section.dart';
import '../widgets/contact_section.dart';
import '../widgets/animated_background.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  void _scrollToSection(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(seconds: 1),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blueGrey),
              child: Center(
                child: Text(
                  'Menu',
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
            ),
            ListTile(title: const Text('Home'), onTap: () { Navigator.pop(context); _scrollToSection(_homeKey); }),
            ListTile(title: const Text('About'), onTap: () { Navigator.pop(context); _scrollToSection(_aboutKey); }),
            ListTile(title: const Text('Skills'), onTap: () { Navigator.pop(context); _scrollToSection(_skillsKey); }),
            ListTile(title: const Text('Projects'), onTap: () { Navigator.pop(context); _scrollToSection(_projectsKey); }),
            ListTile(title: const Text('Contact'), onTap: () { Navigator.pop(context); _scrollToSection(_contactKey); }),
          ],
        ),
      ),
      body: AnimatedBackground(
        child: Column(
          children: [
            Header(
              onNavTap: (index) {
                if (index == 0) _scrollToSection(_homeKey);
                if (index == 1) _scrollToSection(_aboutKey);
                if (index == 2) _scrollToSection(_skillsKey);
                if (index == 3) _scrollToSection(_projectsKey);
                if (index == 4) _scrollToSection(_contactKey);
              },
            ),
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    Container(key: _homeKey, child: const HeroSection()),
                    Container(key: _aboutKey, child: const AboutSection()),
                    Container(key: _skillsKey, child: const SkillsSection()),
                    Container(key: _projectsKey, child: const ProjectsSection()),
                    Container(key: _contactKey, child: const ContactSection()),
                  ],
                ),
              ),
            ),
            const Footer(),
          ],
        ),
      ),
    );
  }
}
