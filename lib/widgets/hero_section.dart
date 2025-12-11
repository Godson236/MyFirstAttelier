import 'package:flutter/material.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue[100],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          // Image
          Container(
            width: 150,
            height: 150,
            decoration: const BoxDecoration(
              color: Colors.blue,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person, size: 80, color: Colors.white),
          ),

          const SizedBox(height: 20),

          // Texte
          const Text(
            "Bienvenue sur ma landing page",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          const Text(
            "Je suis Axel Yandoba, développeur en formation Flutter.",
            style: TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 20),

          // Bouton
          ElevatedButton(onPressed: () {}, child: const Text("Commencer")),
        ],
      ),
    );
  }
}
