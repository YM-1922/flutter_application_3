// lib/screens/profile_screen.dart

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

// ---------- Configurable constants ----------
const String contactEmail = 'youssef.mansour@example.com';
const String facebookUrl = 'https://facebook.com/YOUR_USERNAME';
const String twitterUrl = 'https://twitter.com/YOUR_USERNAME';
const String instagramUrl = 'https://instagram.com/YOUR_USERNAME';
const String linkedinUrl = 'https://linkedin.com/in/YOUR_USERNAME';

// Accent color used for job title and button text
const Color accentColor = Color(0xFF6C63FF); // Purple/blue accent

Future<void> openSocialLink(String url) async {
  final Uri uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } else {
    // Handle error in production app
    debugPrint('Could not launch $url');
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              'assets/images/background.jpg',
              fit: BoxFit.cover,
            ),
          ),
          // Dark overlay
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.55),
            ),
          ),
          // Main content
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final double avatarSize = (constraints.maxWidth * 0.4)
                    .clamp(170.0, 200.0);
                return SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(vertical: 40.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Profile avatar
                      Container(
                        width: avatarSize,
                        height: avatarSize,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            'assets/images/profile.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      const Text(
                        'Hello I am',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Youssef Mansour',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Flutter Developer',
                        style: const TextStyle(
                          color: accentColor,
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24.0),
                        child: Text(
                          'Passionate about building beautiful apps and great user experiences.',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 30),
                      // Hire Me button
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: accentColor,
                          shape: const StadiumBorder(),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 14,
                          ),
                          elevation: 6,
                        ),
                        onPressed: () => openSocialLink('mailto:$contactEmail'),
                        child: const Text(
                          'Hire Me',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                      // Social media icons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            icon: const FaIcon(FontAwesomeIcons.facebook, color: Colors.white, size: 36),
                            onPressed: () => openSocialLink(facebookUrl),
                          ),
                          const SizedBox(width: 20),
                          IconButton(
                            icon: const FaIcon(FontAwesomeIcons.xTwitter, color: Colors.white, size: 36),
                            onPressed: () => openSocialLink(twitterUrl),
                          ),
                          const SizedBox(width: 20),
                          IconButton(
                            icon: const FaIcon(FontAwesomeIcons.instagram, color: Colors.white, size: 36),
                            onPressed: () => openSocialLink(instagramUrl),
                          ),
                          const SizedBox(width: 20),
                          IconButton(
                            icon: const FaIcon(FontAwesomeIcons.linkedinIn, color: Colors.white, size: 36),
                            onPressed: () => openSocialLink(linkedinUrl),
                          ),
                        ],
                      ),
                    ],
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
