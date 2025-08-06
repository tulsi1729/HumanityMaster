import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('About Us'),
        backgroundColor: const Color(0xFFF9C9CB),
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          color: const Color(0xFFF9C9CB),
          padding: const EdgeInsets.symmetric(vertical: 80),
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: 20,
            runSpacing: 20,
            children: [
              _buildFeatureCard(Icons.send, "Helpful", "Pellentesquequamtis arcu malesuada in. Donec urna sem, rutrum sit amet pellentesque vel, suscipit at metus."),
              _buildFeatureCard(Icons.emoji_objects, "Dedicated", "Pellentesquequamtis arcu malesuada in. Donec urna sem, rutrum sit amet pellentesque vel, suscipit at metus."),
              _buildFeatureCard(Icons.thumb_up_alt, "Perfect People", "Pellentesquequamtis arcu malesuada in. Donec urna sem, rutrum sit amet pellentesque vel, suscipit at metus."),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureCard(IconData icon, String title, String desc) {
    return Container(
      width: 260,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.teal.shade100.withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, size: 48, color: Colors.teal.shade900),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
