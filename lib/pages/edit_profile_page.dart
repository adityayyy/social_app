import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../services/auth_service.dart';

class EditProfilePage extends ConsumerStatefulWidget {
  const EditProfilePage({super.key});

  @override
  ConsumerState<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends ConsumerState<EditProfilePage> {
  late TextEditingController _nameController;
  late TextEditingController _usernameController;

  @override
  void initState() {
    super.initState();
    final auth = ref.read(authProvider);
    _nameController = TextEditingController(text: auth.name ?? "");
    _usernameController = TextEditingController(text: auth.username ?? "");
  }

  Future<void> _pickAvatar() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      ref.read(authProvider.notifier).updateAvatar(picked.path);
    }
  }

  Future<void> _pickBanner() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      ref.read(authProvider.notifier).updateBanner(picked.path);
    }
  }

  void _save() {
    ref.read(authProvider.notifier).updateProfile(
      _nameController.text.trim(),
      _usernameController.text.trim(),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profile"),
        actions: [
          TextButton(
            onPressed: _save,
            child: const Text("Save"),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GestureDetector(
            onTap: _pickBanner,
            child: Container(
              height: 140,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                image: auth.bannerPath != null
                    ? DecorationImage(
                  image: FileImage(File(auth.bannerPath!)),
                  fit: BoxFit.cover,
                )
                    : null,
              ),
              child: const Center(child: Text("Tap to change banner")),
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: GestureDetector(
              onTap: _pickAvatar,
              child: CircleAvatar(
                radius: 48,
                backgroundImage: auth.avatarPath != null
                    ? FileImage(File(auth.avatarPath!))
                    : null,
                child: auth.avatarPath == null
                    ? const Icon(Icons.person, size: 48)
                    : null,
              ),
            ),
          ),
          const SizedBox(height: 24),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: "Name"),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _usernameController,
            decoration: const InputDecoration(labelText: "Username"),
          ),
        ],
      ),
    );
  }
}
