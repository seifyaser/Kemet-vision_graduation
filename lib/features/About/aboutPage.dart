import 'dart:ui';
import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  static const Color egyptGold = Color(0xFF8B6F47);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFEF9),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity, 
        child: ListView(
          physics: BouncingScrollPhysics(),
          children: <Widget>[Image.asset(
            "assets/LogoSplash.png",
            height: 180,
                    
          ),
            
                       // const SizedBox(height: 15),
            
          /// Card
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 24),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.85),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: Colors.black,
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              children: const [
                Text(
                  "Kemet Vision",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: egyptGold,
                    letterSpacing: 1.1,
                  ),
                ),
            
                SizedBox(height: 8),
            
                Text(
                  "Your smart guide to exploring Egypt",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    fontStyle: FontStyle.italic,
                    color: Colors.black87,
                  ),
                ),
            
                SizedBox(height: 24),
            
                Text(
                  "Kemet Vision is a tourism application designed to help tourists "
                  "and explorers discover Egypt’s most iconic landmarks, historical "
                  "sites, and hidden gems.\n\n"
                  "The app provides curated places, clear information, and an easy "
                  "browsing experience to make every trip more enjoyable and meaningful.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.6,
                    color: Colors.black87,
                  ),
                ),
            
                SizedBox(height: 28),
            
                Divider(color: Colors.black26),
            
                SizedBox(height: 16),
            
                Text(
                  "Version 1.0.0",
                  style: TextStyle(fontSize: 13, color: Colors.black54),
                ),
            
                SizedBox(height: 6),
            
                Text(
                  "Developed by Kemet Vision Team",
                  style: TextStyle(fontSize: 13, color: Colors.black54),
                ),
            
                SizedBox(height: 6),
            
                Text(
                  "© 2026 All rights reserved",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.black45,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ]),
      ),
    );
  }
}
