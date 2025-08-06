import 'package:flutter/material.dart';
import 'package:humanity_master/home/news_paper_section.dart';
import 'package:humanity_master/home/views/blog_section.dart';
import 'package:humanity_master/home/views/carousel_section.dart';
import 'package:humanity_master/home/views/what_say.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9CFCF),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            CarouselSection(),
            SizedBox(height: 20),
            NewsPaperSection(),
            SizedBox(height: 20),
            BlogSection(),
            WhatPeopleSayAndSupporters(),
          ],
        ),
      ),
    );
  }
}
