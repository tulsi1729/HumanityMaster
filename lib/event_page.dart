import 'package:flutter/material.dart';

class EventsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Color(0xFFF9C9CB),
        body: TabBarView(
          children: [
            EventsTabContent(title: 'Overview'),
            EventsTabContent(title: 'Recent Event'),
            EventsTabContent(title: 'Upcoming Event'),
          ],
        ),
      ),
    );
  }
}
class EventsTabContent extends StatelessWidget {
  final String title;

  const EventsTabContent({required this.title});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 600) {
          return Row(
            children: [
              Expanded(flex: 2, child: _buildEventList()),
              Expanded(flex: 1, child: _buildSidebar()),
            ],
          );
        } else {
          return ListView(
            children: [
              _buildEventList(),
              SizedBox(height: 20),
              _buildSidebar(),
            ],
          );
        }
      },
    );
  }

  Widget _buildEventList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(12),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Card(
          margin: EdgeInsets.only(bottom: 16),
          child: Padding(
            padding: EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  'assets/images/child_1.png',
                  width: double.infinity,
                  height: 120,
                  fit: BoxFit.cover,
                ),
                SizedBox(height: 12),
                Text(
                  'Standard tab panel created on bootstrap using nav-tabs',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'From talks to charity drives to community service, this is where you can find out what\'s going on, and sign up!',
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    OutlinedButton(
                      onPressed: () {},
                      child: Text('Read More'),
                    ),
                    SizedBox(width: 8),
                    OutlinedButton(
                      onPressed: () {},
                      child: Text('Register Now'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSidebar() {
    return Padding(
      padding: EdgeInsets.all(12),
      child: Column(
        children: [
          _buildSidebarItem(
            title: 'Enrichment Camps',
            description:
                'Nam consequat lacus purus, ac hendrerit ipsum pellentesque ut.',
            progress: 0.7,
            imagePath: 'assets/images/child_3.jpg',
          ),
          SizedBox(height: 20),
          _buildSidebarItem(
            title: 'Family Engagement',
            description:
                'Nam consequat lacus purus, ac hendrerit ipsum pellentesque ut.',
            progress: 0.5,
            imagePath: 'assets/images/child_2.jpg',
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarItem({
    required String title,
    required String description,
    required double progress,
    required String imagePath,
  }) {
    return Container(
      padding: EdgeInsets.all(8),
      color: Color(0xFFFCDCDC),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            imagePath,
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 4),
          Text(description),
          SizedBox(height: 8),
          LinearProgressIndicator(value: progress),
        ],
      ),
    );
  }
}

