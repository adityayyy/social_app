import 'package:flutter/material.dart';

import 'edit_profile_page.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        children: [
          const SizedBox(height: 12),

          _section("Account"),
          _tile(
            context,
            icon: Icons.edit,
            title: "Edit Profile",
            subtitle: "Change avatar, banner, username",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const EditProfilePage(),
                ),
              );
            },
          ),

          _section("App"),
          _tile(
            context,
            icon: Icons.notifications_outlined,
            title: "Notifications",
          ),
          _tile(
            context,
            icon: Icons.privacy_tip_outlined,
            title: "Privacy",
          ),

          _section("About"),
          _tile(
            context,
            icon: Icons.info_outline,
            title: "About UniLoop",
          ),
        ],
      ),
    );
  }

  Widget _section(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 12,
          color: Colors.grey,
        ),
      ),
    );
  }

  Widget _tile(
      BuildContext context, {
        required IconData icon,
        required String title,
        String? subtitle,
        VoidCallback? onTap,
      }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
