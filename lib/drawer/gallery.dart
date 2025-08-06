import 'package:flutter/material.dart';

class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  final List<String> imagePaths = const [
    'assets/images/child_1.png',
    'assets/images/child_2.jpg',
    'assets/images/child_3.jpg',
    'assets/images/donner_1.png',
    'assets/images/img1.png',
    'assets/images/img3.png',
    'assets/images/donner_1.png',
    'assets/images/img1.png',
    'assets/images/img3.png',
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    int crossAxisCount = 1;
    if (width > 1000) {
      crossAxisCount = 4;
    } else if (width > 600) {
      crossAxisCount = 3;
    } else {
      crossAxisCount = 2;
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF9C9CB), // Light pink like HTML
      appBar: AppBar(
        title: const Text('Gallery',style: TextStyle(fontWeight: FontWeight.bold),),
        backgroundColor: const Color(0xFFF9C9CB),
        elevation: 4,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: imagePaths.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            return Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    imagePaths[index],
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
