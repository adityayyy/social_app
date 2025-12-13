import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../services/posts_service.dart';

class ComposePostSheet extends ConsumerStatefulWidget {
  const ComposePostSheet({super.key});

  @override
  ConsumerState<ComposePostSheet> createState() => _ComposePostSheetState();
}

class _ComposePostSheetState extends ConsumerState<ComposePostSheet> {
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();

  File? _image;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked =
    await picker.pickImage(source: ImageSource.gallery, imageQuality: 85);

    if (picked != null) {
      setState(() {
        _image = File(picked.path);
      });
    }
  }

  void _submit() {
    if (_titleController.text.trim().isEmpty) return;

    ref.read(postsProvider).addPost(
      author: "you",
      title: _titleController.text.trim(),
      body: _bodyController.text.trim(),
      mediaUrls: _image != null ? [_image!.path] : [],
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
      EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Create Post",
                style: Theme.of(context).textTheme.titleMedium,
              ),

              const SizedBox(height: 12),

              TextField(
                controller: _titleController,
                decoration: const InputDecoration(
                  hintText: "Title",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 8),

              TextField(
                controller: _bodyController,
                maxLines: 4,
                decoration: const InputDecoration(
                  hintText: "Write something…",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 12),

              if (_image != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(
                    _image!,
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

              const SizedBox(height: 8),

              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.image_outlined),
                    onPressed: _pickImage,
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: _submit,
                    child: const Text("Post"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
