import 'package:flutter/material.dart';

class DonatePage extends StatelessWidget {
  const DonatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9C9CB),
      appBar: AppBar(
        title: const Text('Donate Here',style: TextStyle(fontWeight: FontWeight.bold),),
        backgroundColor: const Color(0xFFF9C9CB),
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),
            const Text(
              'Join us in helping people survive and rebuild their lives.',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            _buildDonationOptions(),
            const SizedBox(height: 10),
            _buildDonationTypeSelector(),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
              ),
              child: const Text("Continue"),
            ),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 30),

            // Statistics Section with background image
            Stack(
              children: [
                Image.asset(
                  'assets/images/blood_donner.jpeg',
                  width: double.infinity,
                  height: 300,
                  fit: BoxFit.cover,
                ),
                Container(
                  width: double.infinity,
                  height: 300,
                  color: Colors.black.withOpacity(0.4),
                ),
                Positioned.fill(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: const [
                      _StatItem(icon: Icons.volunteer_activism, value: "106", label: "Happy Volunteers"),
                      _StatItem(icon: Icons.location_on, value: "26", label: "Countries Served"),
                      _StatItem(icon: Icons.emoji_events, value: "14", label: "Awards Win"),
                      _StatItem(icon: Icons.attach_money, value: "106", label: "Million USD Donated"),
                    ],
                  ),
                ),
              ],
            ),

          ],
        ),
      ),
    );
  }

  Widget _buildDonationOptions() {
    final List<String> amounts = ["\$15", "\$25", "\$50", "\$75", "\$100"];
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      alignment: WrapAlignment.center,
      children: [
        for (final amount in amounts)
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
            child: Text(amount),
          ),
        SizedBox(
          width: 80,
          height: 38,
          child: TextField(
            decoration: InputDecoration(
              hintText: '\$100',
              contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDonationTypeSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Radio(value: true, groupValue: true, onChanged: (_) {}),
        const Text("Single Donation"),
        const SizedBox(width: 20),
        Radio(value: false, groupValue: true, onChanged: (_) {}),
        const Text("Monthly Donation"),
      ],
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _StatItem({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: Colors.white, size: 32),
        const SizedBox(height: 6),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
      ],
    );
  }
}
