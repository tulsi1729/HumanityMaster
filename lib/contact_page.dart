import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF9C9CB),
      body: LayoutBuilder(
        builder: (context, constraints) {
          bool isWide = constraints.maxWidth > 600;

          return SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                isWide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: _buildContactInfo()),
                          SizedBox(width: 32),
                          Expanded(child: _buildForm()),
                        ],
                      )
                    : Column(
                        children: [
                          _buildContactInfo(),
                          SizedBox(height: 32),
                          _buildForm(),
                        ],
                      ),

                SizedBox(height: 32),
                // Map Section
                _buildMapPlaceholder(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildContactInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Morbi rutrum massa eget mi gravida, sit amet mollis magna gravida. "
          "Morbi sodales, ligula quis ornare bibendum, magna erat convallis ipsum.",
        ),
        SizedBox(height: 16),
        Row(
          children: [
            Icon(Icons.email),
            SizedBox(width: 8),
            Text("humanity@gmail.com"),
          ],
        ),
        SizedBox(height: 8),
        Row(
          children: [
            Icon(Icons.phone),
            SizedBox(width: 8),
            Text("+(84) XXX-349-0660"),
          ],
        ),
        SizedBox(height: 8),
        Row(
          children: [
            Icon(Icons.print),
            SizedBox(width: 8),
            Text("Fax: (+84) 740-349-0660"),
          ],
        ),
        SizedBox(height: 8),
        Row(
          children: [
            Icon(Icons.location_on),
            SizedBox(width: 8),
            Expanded(child: Text("TechNext, Sylhet")),
          ],
        ),
      ],
    );
  }

  Widget _buildForm() {
    return Column(
      children: [
        TextField(
          decoration: InputDecoration(labelText: 'Name', border: OutlineInputBorder()),
        ),
        SizedBox(height: 16),
        TextField(
          decoration: InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
        ),
        SizedBox(height: 16),
        TextField(
          maxLines: 5,
          decoration: InputDecoration(labelText: 'Message', border: OutlineInputBorder()),
        ),
        SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green,foregroundColor: Colors.white),
            child: Text("Send Message"),
          ),
        ),
      ],
    );
  }

  Widget _buildMapPlaceholder() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Our Location",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 12),
        Container(
          height: 300,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.grey[300],
          ),
            child:Image.asset('assets/images/location_map.png'),

        ),
      ],
    );
  }
}
