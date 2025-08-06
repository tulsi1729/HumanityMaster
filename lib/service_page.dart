import 'package:flutter/material.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9CFCF),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: const [
              ServiceCard(
                imageUrl: 'assets/images/img1.png',
                title: 'Enrichment Camps',
                description:
                    'Nam consequat lacus purus, ac hendrerit ipsum pellentesque ut. Mauris orci ante, sodales ut lorem sed, semper aliquam diam.',
                likes: 425,
              ),
              SizedBox(height: 16),
              ServiceCard(
                imageUrl: 'assets/images/img1.png',
                title: 'Making it Right',
                description:
                    'Duis ut enim nibh. Suspendisse auctor mi eros, eu fermentum nisi iaculis eget. In porta elementum imperdiet.',
                likes: 1022,
              ),
              SizedBox(height: 16),
              ServiceCard(
                imageUrl: 'assets/images/img1.png',
                title: 'Volunteer Spotlight',
                description:
                    'Ac hendrerit ipsum pellentesque ut. Mauris orci ante, sodales ut lorem sed, semper aliquam diam.',
                likes: 1658,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String description;
  final int likes;

  const ServiceCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.likes,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(imageUrl, fit: BoxFit.cover, width: double.infinity, height: 180),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
                const SizedBox(height: 8),
                Text(description),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      'Read More',
                      style: TextStyle(color: Colors.blue, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Icon(Icons.favorite_border, size: 18, color: Colors.blue),
                    const SizedBox(width: 4),
                    Text('$likes'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
