import 'package:flutter/material.dart';
import 'package:my_portfolio/core/constants/colors.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 80,
        vertical: 60,
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          /// TEXTE À GAUCHE
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  "Salut",
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Je suis\nDado Watt",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 64,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  "Développeur Web,\nWeb-Mobile plus Intelligence Artificielle",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 20,
                    height: 1.8,
                  ),
                ),

                const SizedBox(height: 40),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,

                    padding: const EdgeInsets.symmetric(
                      horizontal: 35,
                      vertical: 22,
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),

                  onPressed: () {},

                  child: const Text(
                    "Me contacter",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 50),

          /// IMAGE À DROITE
          Expanded(
            child: Center(
              child: Container(
                width: 400,
                height: 400,

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),

                  border: Border.all(
                    color: AppColors.borderColor,
                    width: 3,
                  ),
                ),

                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),

                  child: Image.asset(
                    'assets/images/avatar.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}