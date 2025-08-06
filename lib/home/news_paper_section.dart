import 'package:flutter/material.dart';

class NewsPaperSection extends StatelessWidget {
  const NewsPaperSection({super.key});

  final List<String> newsImages = const [
    'assets/images/newpaper_1.png',
    'assets/images/newpaper_1.png',
    'assets/images/newpaper_1.png',
    'assets/images/newpaper_1.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        sectionTitle('News ', 'Paper Articles'),
        const SizedBox(height: 10),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: newsImages.length,
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.only(right: 10),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  newsImages[index],
                  width: 160,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Center(
          child: ElevatedButton(
            onPressed: () {},
            child: const Text("View All"),
          ),
        ),
      ],
    );
  }
  Widget sectionTitle(String bold, String normal) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16.0),
    child: RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 24, color: Colors.black87),
        children: [
          TextSpan(
            text: bold,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          TextSpan(text: normal),
        ],
      ),
    ),
  );
}

}
