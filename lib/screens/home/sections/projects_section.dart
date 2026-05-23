import 'package:flutter/material.dart';
import 'package:my_portfolio/core/constants/colors.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 80,
        vertical: 80,
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            "Mes Projets",
            style: TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 50),

          Wrap(
            spacing: 25,
            runSpacing: 25,
            children: [

              _projectCard(
                "Portfolio Flutter",
                "Application portfolio moderne réalisée avec Flutter.",
              ),

              _projectCard(
                "Application IA",
                "Projet intégrant des fonctionnalités d'intelligence artificielle.",
              ),

              _projectCard(
                "Site E-commerce",
                "Plateforme e-commerce responsive développée en Django.",
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _projectCard(String title, String description) {
    return Container(
      width: 350,
      padding: const EdgeInsets.all(25),

      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Container(
            height: 180,
            decoration: BoxDecoration(
              color: Colors.black26,
              borderRadius: BorderRadius.circular(16),
            ),
          ),

          const SizedBox(height: 20),

          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            description,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 16,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}