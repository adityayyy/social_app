import 'package:flutter/material.dart';

class ProfileBanner extends StatelessWidget {
  final String username;
  final String? bannerUrl;

  const ProfileBanner({
    super.key,
    required this.username,
    required this.bannerUrl,
  });

  @override
  Widget build(BuildContext context) {
    final fallbackGradient = Container(
      height: 170,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF3B1B84),
            Color(0xFF6A3FCB),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
    );

    return Stack(
      alignment: Alignment.bottomLeft,
      children: [
        /// --- BANNER ---
        ClipRRect(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
          child: bannerUrl == null
              ? fallbackGradient
              : Image.network(
            bannerUrl!,
            height: 170,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),

        /// --- AVATAR ---
        Padding(
          padding: const EdgeInsets.only(left: 18, bottom: 14),
          child: CircleAvatar(
            radius: 40,
            backgroundColor: Colors.white,
            child: CircleAvatar(
              radius: 36,
              child: Text(
                username.substring(0, 1).toUpperCase(),
                style:
                const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
