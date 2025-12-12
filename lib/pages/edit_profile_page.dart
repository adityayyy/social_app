import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/auth_service.dart';

class EditProfilePage extends ConsumerStatefulWidget {
  const EditProfilePage({super.key});

  @override
  ConsumerState<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends ConsumerState<EditProfilePage> {
  late TextEditingController name;
  late TextEditingController bio;
  late TextEditingController avatar;
  late TextEditingController banner;

  @override
  void initState() {
    final auth = ref.read(authProvider);
    name = TextEditingController(text: auth.username);
    bio = TextEditingController(text: auth.bio);
    avatar = TextEditingController(text: auth.avatarUrl ?? "");
    banner = TextEditingController(text: auth.bannerUrl ?? "");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Profile")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: "Name"),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: bio,
              decoration: const InputDecoration(labelText: "Bio"),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: avatar,
              decoration:
              const InputDecoration(labelText: "Avatar Image URL"),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: banner,
              decoration:
              const InputDecoration(labelText: "Banner Image URL"),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () {
                ref.read(authProvider).updateProfile(
                  newName: name.text.trim(),
                  newBio: bio.text.trim(),
                  newAvatar:
                  avatar.text.trim().isEmpty ? null : avatar.text.trim(),
                  newBanner:
                  banner.text.trim().isEmpty ? null : banner.text.trim(),
                );
                Navigator.pop(context);
              },
              child: const Text("Save"),
            )
          ],
        ),
      ),
    );
  }
}
