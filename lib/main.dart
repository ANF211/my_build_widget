import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MovieHomePage(),
    );
  }
}

class MovieHomePage extends StatelessWidget {
  final List<String> nowPlaying = [
    'assets/deadpool.jpeg',
    'assets/spiderman.jpeg',
    'assets/batman.jpeg',
  ];

  final List<String> trending = [
    'assets/badboys.jpeg',
    'assets/avatar.jpeg',
    'assets/superman.jpeg',
  ];

  final List<String> popular = [
    'assets/fabelman.jpeg',
    'assets/jurassic.jpeg',
    'assets/topgun.jpeg',
  ];

  final List<String> topRated = [
    'assets/perfectdays.jpeg',
    'assets/interstellar.jpeg',
    'assets/inception.jpeg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Now Playing Carousel
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Now Playing",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            CarouselSlider(
              items: nowPlaying.map((image) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(image, fit: BoxFit.cover, width: 300),
                );
              }).toList(),
              options: CarouselOptions(
                height: 220,
                autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 0.7,
              ),
            ),

            // Trending
            buildMovieSection("Trending", trending),

            // Popular
            buildMovieSection("Popular", popular),

            // Top Rated
            buildMovieSection("Top Rated", topRated),
          ],
        ),
      ),
    );
  }

  Widget buildMovieSection(String title, List<String> images) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "More",
                  style: TextStyle(color: Colors.redAccent, fontSize: 14),
                ),
              ],
            ),
          ),
          SizedBox(height: 8),
          SizedBox(
            height: 160,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: images.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 8),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      images[index],
                      width: 110,
                      height: 160,
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
