import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../services/auth_service.dart';
import 'settings_page.dart';

class TeacherProfilePage extends ConsumerWidget {
  const TeacherProfilePage({super.key});

  Future<void> _pickAvatar(BuildContext context, WidgetRef ref) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      ref.read(authProvider.notifier).updateAvatar(picked.path);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);

    return Scaffold(
      body: ListView(
        children: [
          /// HEADER
          Container(
            height: 180,
            color: Colors.grey.shade300,
            child: Stack(
              children: [
                Positioned(
                  top: 40,
                  right: 16,
                  child: IconButton(
                    icon: const Icon(Icons.settings, color: Colors.white),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SettingsPage(),
                        ),
                      );
                    },
                  ),
                ),

                /// AVATAR
                Positioned(
                  bottom: -36,
                  left: 16,
                  child: GestureDetector(
                    onTap: () => _pickAvatar(context, ref),
                    child: CircleAvatar(
                      radius: 42,
                      backgroundColor: Colors.grey.shade200,
                      backgroundImage: auth.avatarPath != null
                          ? FileImage(File(auth.avatarPath!))
                          : null,
                      child: auth.avatarPath == null
                          ? const Icon(Icons.person, size: 40)
                          : null,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 48),

          /// NAME + EMAIL
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// NAME
                Text(
                  auth.name,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 6),

                /// EMAIL
                if (auth.email != null)
                  Text(
                    auth.email!,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: Colors.grey),
                  ),

                const SizedBox(height: 16),

                /// ROLE CHIP
                const Chip(
                  label: Text("TEACHER"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
