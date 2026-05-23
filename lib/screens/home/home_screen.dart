import 'package:flutter/material.dart';
import 'package:my_portfolio/screens/home/sections/contact_section.dart';
import 'package:my_portfolio/screens/home/sections/header_section.dart';
import 'package:my_portfolio/screens/home/sections/hero_section.dart';
import 'package:my_portfolio/screens/home/sections/projects_section.dart';
import 'package:my_portfolio/screens/home/sections/skills_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void scrollToSection(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final homeKey = GlobalKey();
    final skillsKey = GlobalKey();
    final projectsKey = GlobalKey();
    final contactKey = GlobalKey();

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [

            HeaderSection(
              onHomeTap: () => scrollToSection(homeKey),
              onSkillsTap: () => scrollToSection(skillsKey),
              onProjectsTap: () => scrollToSection(projectsKey),
              onContactTap: () => scrollToSection(contactKey),
            ),

            HeroSection(
              key: homeKey,
            ),

            SkillsSection(
              key: skillsKey,
            ),

            ProjectsSection(
              key: projectsKey,
            ),

            ContactSection(
              key: contactKey,
            ),
          ],
        ),
      ),
    );
  }
}