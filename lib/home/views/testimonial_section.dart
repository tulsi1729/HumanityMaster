import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class TestimonialSection extends StatelessWidget {
  const TestimonialSection({super.key});

  final List<Map<String, String>> testimonials = const [
    {
      'name': 'Priya Reddy',
      'role': 'Volunteer',
      'image': 'assets/images/profile.png',
      'testimonial':
          'Volunteering at the foundation has been life-changing. Seeing the direct impact of our efforts in saving lives is a reward unlike any other.',
    },
    {
      'name': 'Rahul Mehta',
      'role': 'Donor',
      'image': 'assets/images/profile.png',
      'testimonial':
          'Supporting this organization has given me a sense of purpose. I know my contributions are making a real difference.',
    },
    {
      'name': 'Anjali Sharma',
      'role': 'Supporter',
      'image': 'assets/images/profile.png',
      'testimonial':
          'The transparency and dedication of the team inspire confidence and motivate me to stay involved.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF9CFCF),
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'What People Say About Us',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.underline,
            ),
          ),
          const SizedBox(height: 24),
          CarouselSlider(
            options: CarouselOptions(
              height: 180,
              autoPlay: true,
              enlargeCenterPage: true,
              viewportFraction: 1,
            ),
            items: testimonials.map((testimonial) {
              return Builder(
                builder: (BuildContext context) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 32,
                        backgroundImage: AssetImage(testimonial['image']!),
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            testimonial['name']!,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            testimonial['role']!,
                            style: const TextStyle(color: Colors.grey),
                          ),
                          const SizedBox(height: 8),
                          SizedBox(
                            width: 250,
                            child: Text(
                              '"${testimonial['testimonial']!}"',
                              style: const TextStyle(
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
