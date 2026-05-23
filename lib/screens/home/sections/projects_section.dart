import 'package:flutter/material.dart';
import 'package:my_portfolio/core/constants/colors.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  Future<void> openGithub(String url) async {

    final Uri uri = Uri.parse(url);

    if (!await launchUrl(uri)) {
      throw Exception('Impossible d’ouvrir le lien');
    }
  }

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
            "Ce que je peux faire",
            style: TextStyle(
              color: Colors.white,
              fontSize: 42,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            "Quelques projets récents réalisés avec Flutter, Web et IA.",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 60),

          Wrap(
            spacing: 30,
            runSpacing: 30,

            children: [

              projectCard(
                image: 'assets/images/project1.jpg',
                title: 'Maktaba Islam (Ebook)',
                description:
                    'Bibliothèque numérique islamique',

                technologies: [
                  'PHP',
                  'Laravel',
                  'Bootstrap',
                ],

                githubUrl: 'https://github.com/Dadowatt/Projet-maktabislamiya',
              ),

              projectCard(
                image: 'assets/images/project2.jpg',
                title: 'Star Buffet',
                description:
                    'Plateforme de gestion de traiteurs',

                technologies: [
                  'Python',
                  'MySQL',
                  'Bootstrap',
                ],

                githubUrl: 'https://github.com/Dadowatt/starbuffet_project',
              ),

              projectCard(
                image: 'assets/images/project3.jpg',
                title: 'JOj News',
                description:
                    'Journal Officiel des Supporters',

                technologies: [
                  'Python',
                  'MySQL',
                  'Bootstrap',
                ],

                githubUrl: 'https://github.com/Dadowatt/joj_news',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget projectCard({
    required String image,
    required String title,
    required String description,
    required List<String> technologies,
    required String githubUrl,
  }) {

    return InkWell(
      borderRadius: BorderRadius.circular(30),

      onTap: () {
        openGithub(githubUrl);
      },

      child: Container(
        width: 360,

        decoration: BoxDecoration(
          color: AppColors.cardColor,
          borderRadius: BorderRadius.circular(30),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            /// IMAGE
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(30),
              ),

              child: Image.asset(
                image,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(25),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    description,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                      height: 1.7,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Wrap(
                    spacing: 10,
                    runSpacing: 10,

                    children: technologies.map((tech) {

                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),

                        decoration: BoxDecoration(
                          color: AppColors.primaryColor.withOpacity(0.15),

                          borderRadius: BorderRadius.circular(30),
                        ),

                        child: Text(
                          tech,
                          style: const TextStyle(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}