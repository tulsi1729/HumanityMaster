import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class TeamPage extends StatelessWidget {
  const TeamPage({super.key});

  final List<Map<String, String>> teamMembers = const [
    {
      'name': 'Jake Smith',
      'role': 'Executive Vice President',
      'image': 'assets/images/child_1.png',
    },
    {
      'name': 'Marissa Swanson',
      'role': 'Chief Executive Officer',
      'image': 'assets/images/child_2.jpg',
    },
    {
      'name': 'Leo Recevuer',
      'role': 'Senior Vice President',
      'image': 'assets/images/child_3.jpg',
    },
    {
      'name': 'Nigel Doe',
      'role': 'Vice President',
      'image': 'assets/images/img1.jpg',
    },
    {
      'name': 'Shasta Carter',
      'role': 'Chief of Staff',
      'image': 'assets/images/child_1.png',
    },
    {
      'name': 'Joanna Verala',
      'role': 'Chief Information Officer',
      'image': 'assets/images/child_3.jpg',
    },
    {
      'name': 'Ben Bradford',
      'role': 'Vice President Advocacy',
      'image': 'assets/images/child_3.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    int crossAxisCount = 2;
    if (width > 1000) {
      crossAxisCount = 4;
    } else if (width > 700) {
      crossAxisCount = 3;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Our Team',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFF9C9CB),
        centerTitle: true,
        elevation: 0,
      ),
      backgroundColor: const Color(0xFFF9C9CB),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          shrinkWrap: true,
          itemCount: teamMembers.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.65,
          ),
          itemBuilder: (context, index) {
            final member = teamMembers[index];
            return _buildTeamCard(
              name: member['name']!,
              role: member['role']!,
              image: member['image']!,
            );
          },
        ),
      ),
    );
  }

 Widget _buildTeamCard({
  required String name,
  required String role,
  required String image,
}) {
  return Card(
    elevation: 4,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              CircleAvatar(radius: 40, backgroundImage: AssetImage(image)),
              const SizedBox(height: 12),
              Text(
                name,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text(
                role,
                style: const TextStyle(fontSize: 13, color: Colors.black54),
                textAlign: TextAlign.center,
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text(
                  'Vivamus placerat accumsan ipsum. Morbi at ipsum consectetur pretium nisi ac convallis justo.',
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ),
            ],
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SocialIcon(icon: Icons.share),
              SocialIcon(icon: Icons.link),
              SocialIcon(icon: Icons.email),
            ],
          ),
        ],
      ),
    ),
  );
}

}

class SocialIcon extends StatelessWidget {
  final IconData icon;
  const SocialIcon({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6.0),
      child: CircleAvatar(
        radius: 14,
        backgroundColor: Colors.blueGrey.shade800,
        child: Icon(icon, size: 16, color: Colors.white),
      ),
    );
  }
}
