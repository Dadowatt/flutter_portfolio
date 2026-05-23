import 'package:flutter/material.dart';
import 'package:my_portfolio/core/constants/colors.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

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
            "Contact",
            style: TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 50),

          SizedBox(
            width: 700,

            child: Column(
              children: [

                _inputField("Votre nom"),

                const SizedBox(height: 20),

                _inputField("Votre email"),

                const SizedBox(height: 20),

                _inputField(
                  "Votre message",
                  maxLines: 6,
                ),

                const SizedBox(height: 30),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 35,
                      vertical: 20,
                    ),
                  ),
                  onPressed: () {},
                  child: const Text(
                    "Envoyer",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputField(
    String hint, {
    int maxLines = 1,
  }) {
    return TextField(
      maxLines: maxLines,

      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          color: Colors.white54,
        ),

        filled: true,
        fillColor: const Color(0xFF1E1E2E),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),

      style: const TextStyle(
        color: Colors.white,
      ),
    );
  }
}