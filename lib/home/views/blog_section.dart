import 'package:flutter/material.dart';

class BlogSection extends StatelessWidget {
  const BlogSection({super.key});

  final List<Map<String, String>> blogPosts = const [
    {
      'image': 'assets/images/img1.png',
      'title': 'Transforming Lives Through Blood Donations',
      'desc':
          'Explore how DanielRaju Foundation has saved countless lives by organizing blood donation camps across the region.',
      'tag': 'Featured Story',
      'likes': '350',
      'comments': '120',
    },
    {
      'image': 'assets/images/img2.png',
      'title': 'Support for Underprivileged Children',
      'desc':
          'Read about our efforts to provide educational fee concessions and opportunities to children in need.',
      'tag': 'Community Impact',
      'likes': '280',
      'comments': '95',
    },
    {
      'image': 'assets/images/img3.png',
      'title': 'COVID-19 Relief Efforts',
      'desc':
          'Discover how DanielRaju Foundation provided life-saving support during the pandemic, including plasma donations.',
      'tag': 'In the Spotlight',
      'likes': '410',
      'comments': '150',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    int crossAxisCount = 1;
    if (width > 900) {
      crossAxisCount = 3;
    } else if (width > 600) {
      crossAxisCount = 2;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        sectionTitle('Blog ', 'News'),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: blogPosts.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 3 / 4,
            ),
            itemBuilder: (context, index) {
              final blog = blogPosts[index];
              return Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    // Navigate to details
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          SizedBox(
                            height: 300,
                            width: double.infinity,
                            child: Image.asset(
                              blog['image']!,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            top: 8,
                            left: 8,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.blue.shade700,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              child: Text(
                                blog['tag']!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              blog['title']!,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                height: 1.3,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              blog['desc']!,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.teal[700],
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  child: const Text("Read More"),
                                ),
                                Row(
                                  children: [
                                    const Icon(Icons.favorite_border, size: 16, color: Colors.blue),
                                    const SizedBox(width: 4),
                                    Text(blog['likes'] ?? '0'),
                                    const SizedBox(width: 12),
                                    const Icon(Icons.comment_outlined, size: 16, color: Colors.blue),
                                    const SizedBox(width: 4),
                                    Text(blog['comments'] ?? '0'),
                                  ],
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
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
          style: const TextStyle(fontSize: 28, color: Colors.black87),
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
