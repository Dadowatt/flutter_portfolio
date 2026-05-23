import 'package:flutter/material.dart';
import 'package:my_portfolio/core/constants/colors.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 80,
        vertical: 80,
      ),

      color: AppColors.cardColor,

      child: Column(
        children: [

          const Text(
            "Compétences",
            style: TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 60),

          Wrap(
            spacing: 20,
            runSpacing: 20,
            children: [

              _skillCard("Flutter"),
              _skillCard("Dart"),
              _skillCard("HTML"),
              _skillCard("CSS"),
              _skillCard("JavaScript"),
              _skillCard("Python"),
              _skillCard("Django"),
              _skillCard("Laravel"),
              _skillCard("Bootstrap"),
              _skillCard("IA"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _skillCard(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 25,
        vertical: 18,
      ),

      decoration: BoxDecoration(
        color: const Color(0xFF1E1E2E),
        borderRadius: BorderRadius.circular(16),
      ),

      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
        ),
      ),
    );
  }
}