import 'package:flutter/material.dart';
import 'package:my_portfolio/core/constants/colors.dart';

class HeaderSection extends StatelessWidget {

  final VoidCallback onHomeTap;
  final VoidCallback onSkillsTap;
  final VoidCallback onProjectsTap;
  final VoidCallback onContactTap;

  const HeaderSection({
    super.key,
    required this.onHomeTap,
    required this.onSkillsTap,
    required this.onProjectsTap,
    required this.onContactTap,
  });

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.all(20),

      child: Container(
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 40),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),

          border: Border.all(
            color: AppColors.borderColor,
            width: 2,
          ),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [

            const Text(
              "Dado Watt",
              style: TextStyle(
                color: AppColors.primaryColor,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            Row(
              children: [

                navItem(
                  "Accueil",
                  onHomeTap,
                ),

                navItem(
                  "Compétences",
                  onSkillsTap,
                ),

                navItem(
                  "Projets",
                  onProjectsTap,
                ),

                navItem(
                  "Contact",
                  onContactTap,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget navItem(
    String title,
    VoidCallback onTap,
  ) {

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),

      child: InkWell(
        onTap: onTap,

        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}