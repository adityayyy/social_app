import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../services/auth_service.dart';
import '../services/posts_service.dart';
import '../widgets/post_card.dart';
import 'settings_page.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  Future<void> _pickImage(
      WidgetRef ref,
      void Function(String path) onPicked,
      ) async {
    final picker = ImagePicker();
    final picked =
    await picker.pickImage(source: ImageSource.gallery, imageQuality: 85);
    if (picked != null) {
      onPicked(picked.path);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);
    final postsService = ref.watch(postsProvider);
    final posts = postsService.postsByAuthor(auth.username);

    return Scaffold(
      appBar: AppBar(
        title: Text("u/${auth.username}"),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsPage()),
              );
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          /// BANNER
          Stack(
            children: [
              GestureDetector(
                onTap: () => _pickImage(
                  ref,
                  ref.read(authProvider.notifier).updateBanner,
                ),
                child: Container(
                  height: 180,
                  color: Colors.grey.shade300,
                  child: auth.bannerPath != null
                      ? Image.file(
                    File(auth.bannerPath!),
                    fit: BoxFit.cover,
                    width: double.infinity,
                  )
                      : const Center(
                    child: Icon(Icons.image, size: 48),
                  ),
                ),
              ),

              /// AVATAR
              Positioned(
                left: 16,
                bottom: -36,
                child: GestureDetector(
                  onTap: () => _pickImage(
                    ref,
                    ref.read(authProvider.notifier).updateAvatar,
                  ),
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.grey.shade400,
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

          const SizedBox(height: 48),

          /// USER INFO
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "u/${auth.username}",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                const Text(
                  "Student • UniLoop",
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          /// STATS
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _stat("Posts", posts.length.toString()),
                const SizedBox(width: 16),
                _stat(
                  "Karma",
                  posts.fold<int>(0, (sum, p) => sum + p.score).toString(),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),
          const Divider(),

          /// POSTS
          if (posts.isEmpty)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Center(
                child: Text(
                  "No posts yet",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            )
          else
            ...posts.map((p) => PostCard(post: p)),
        ],
      ),
    );
  }

  Widget _stat(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}
