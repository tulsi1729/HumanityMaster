import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class CarouselSection extends StatelessWidget {
  const CarouselSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> carouselImages = [
      'assets/images/img2.png',
      'assets/images/img3.png',
      'assets/images/img1.png',
    ];

    return CarouselSlider(
      items: carouselImages.map((img) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            img,
            fit: BoxFit.cover,
            width: double.infinity,
          ),
        );
      }).toList(),
      options: CarouselOptions(
        height: 200,
        enlargeCenterPage: true,
        autoPlay: true,
        autoPlayInterval: const Duration(seconds: 3),
        viewportFraction: 0.8,
      ),
    );
  }
}
