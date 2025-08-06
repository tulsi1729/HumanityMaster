import 'package:flutter/material.dart';
import 'package:humanity_master/contact_page.dart';
import 'package:humanity_master/drawer/about_us_page.dart';
import 'package:humanity_master/drawer/donner_page.dart';
import 'package:humanity_master/drawer/gallery.dart';
import 'package:humanity_master/drawer/team_page.dart';
import 'package:humanity_master/event_page.dart';
import 'package:humanity_master/home_page.dart';
import 'package:humanity_master/service_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const ServicesPage(),
    EventsPage(),
    ContactPage(),
  ];

  final List<BottomNavigationBarItem> _navItems = const [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
    BottomNavigationBarItem(
      icon: Icon(Icons.home_repair_service),
      label: 'Service',
    ),
    BottomNavigationBarItem(icon: Icon(Icons.event), label: 'Event'),
    BottomNavigationBarItem(icon: Icon(Icons.contact_page), label: 'Contact'),
  ];

final List<String> _titles = [
  'Humanity Master',
  'Services',
  'Events',
  'Contact',
];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: _buildDrawer(),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF9C9CB),
        elevation: 0,
        leading: Builder(
          builder: (context) => GestureDetector(
            onTap: () => Scaffold.of(context).openDrawer(),
            child: Image.asset('assets/images/logo.png', height: 60),
          ),
        ),
        title: Text(
  _titles[_currentIndex],
  style: const TextStyle(
    fontWeight: FontWeight.bold,
    color: Colors.teal,
    fontSize: 20,
  ),
),

        centerTitle: true,
      ),

      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        items: _navItems,
        selectedItemColor: const Color.fromARGB(255, 0, 125, 113),
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: Color(0xFFF9C9CB),

        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  Widget _buildDrawer() {
  return Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        DrawerHeader(
          decoration: const BoxDecoration(color: Color(0xFFF9C9CB)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset('assets/images/logo.png', height: 60),
              const SizedBox(height: 8),
              const Text(
                'Humanity Master',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        ListTile(
          leading: const Icon(Icons.image),
          title: const Text('Gallery'),
          onTap: () {
            Navigator.pop(context); // close drawer
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const GalleryPage()),
            );
          },
        ),
        ListTile(
          leading: const Icon(Icons.group),
          title: const Text('Team'),
          onTap: () {
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const TeamPage()),
            );
          },
        ),
        ListTile(
          leading: const Icon(Icons.volunteer_activism),
          title: const Text('Donate'),
          onTap: () {
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const DonatePage()),
            );
          },
        ),
        ListTile(
          leading: const Icon(Icons.info),
          title: const Text('About'),
          onTap: () {
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AboutPage()),
            );
          },
        ),
      ],
    ),
  );
}


  void _onDrawerItemTap(int index) {
    Navigator.pop(context); // Close drawer
    setState(() {
      _currentIndex = index;
    });
  }
}
