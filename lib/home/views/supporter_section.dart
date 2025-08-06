import 'package:flutter/material.dart';

class SupportersSection extends StatelessWidget {
  const SupportersSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> supporterLogos = List.generate(
      6,
      (index) => 'assets/images/home_logo.png',
    );

    return Container(
      color: const Color(0xFFF9CFCF),
      padding: const EdgeInsets.symmetric(vertical: 32),
      width: double.infinity,
      child: Column(
        children: [
          const Text(
            'Our Supporters',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.underline,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: supporterLogos.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Image.asset(
                    supporterLogos[index],
                    width: 80,
                    fit: BoxFit.contain,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
