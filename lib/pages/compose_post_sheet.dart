import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/posts_service.dart';
import '../services/auth_service.dart';

class ComposePostSheet extends ConsumerStatefulWidget {
  const ComposePostSheet({super.key});

  @override
  ConsumerState<ComposePostSheet> createState() =>
      _ComposePostSheetState();
}

class _ComposePostSheetState extends ConsumerState<ComposePostSheet> {
  final _title = TextEditingController();
  final _body = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);

    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: Container(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Create Post",
                style: Theme.of(context).textTheme.titleLarge),

            const SizedBox(height: 12),

            TextField(
              controller: _title,
              decoration:
              const InputDecoration(labelText: "Post title"),
            ),

            TextField(
              controller: _body,
              maxLines: null,
              decoration:
              const InputDecoration(labelText: "Post body"),
            ),

            const SizedBox(height: 14),

            ElevatedButton.icon(
              icon: const Icon(Icons.send),
              label: const Text("Post"),
              onPressed: () {
                if (_title.text.trim().isEmpty) return;

                ref.read(postsProvider).addPost(
                  author: auth.username,
                  title: _title.text.trim(),
                  body: _body.text.trim(),
                );

                Navigator.pop(context);
              },
            )
          ],
        ),
      ),
    );
  }
}
