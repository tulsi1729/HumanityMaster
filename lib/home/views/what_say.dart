import 'package:flutter/material.dart';
import 'package:humanity_master/home/views/supporter_section.dart';
import 'package:humanity_master/home/views/testimonial_section.dart';

class WhatPeopleSayAndSupporters extends StatelessWidget {
  const WhatPeopleSayAndSupporters({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        TestimonialSection(),
        SizedBox(height: 30),
        SupportersSection(),
      ],
    );
  }
}
