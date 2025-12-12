import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/posts_service.dart';
import '../widgets/media_viewer.dart';

class PostDetailPage extends ConsumerStatefulWidget {
  final String postId;

  const PostDetailPage({super.key, required this.postId});

  @override
  ConsumerState<PostDetailPage> createState() => _PostDetailPageState();
}

class _PostDetailPageState extends ConsumerState<PostDetailPage> {
  final _commentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final postsService = ref.watch(postsProvider);
    final post = postsService.posts.firstWhere((p) => p.id == widget.postId);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Post"),
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // AUTHOR
                Text(
                  "u/${post.author}",
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium
                      ?.copyWith(color: Colors.grey),
                ),
                const SizedBox(height: 6),

                // TITLE
                Text(
                  post.title,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                // BODY
                Text(
                  post.body,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),

                const SizedBox(height: 12),

                // MEDIA
                if (post.mediaUrls.isNotEmpty)
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MediaViewer(urls: post.mediaUrls),
                        ),
                      );
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        post.mediaUrls.first,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                const SizedBox(height: 20),

                // ACTION BAR
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_upward),
                      onPressed: () =>
                          ref.read(postsProvider).upvote(post.id),
                    ),
                    Text(
                      post.score.toString(),
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(width: 16),
                    const Icon(Icons.mode_comment_outlined),
                    const SizedBox(width: 4),
                    Text(post.comments.length.toString()),
                  ],
                ),

                const Divider(height: 32),

                // COMMENTS
                Text(
                  "Comments",
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),

                if (post.comments.isEmpty)
                  const Text(
                    "No comments yet. Be the first one!",
                    style: TextStyle(color: Colors.grey),
                  ),

                ...post.comments.map(
                      (c) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "u/${c.author}",
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 4),
                        Text(c.body),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // COMMENT INPUT BAR
          SafeArea(
            child: Container(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                border: const Border(
                  top: BorderSide(color: Colors.black12),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _commentController,
                      decoration: const InputDecoration(
                        hintText: "Add a comment…",
                        border: OutlineInputBorder(
                          borderRadius:
                          BorderRadius.all(Radius.circular(16)),
                        ),
                        isDense: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.send),
                    onPressed: () {
                      if (_commentController.text.trim().isEmpty) return;

                      ref.read(postsProvider).addComment(
                        post.id,
                        Comment(
                          author: "you",
                          body: _commentController.text.trim(),
                        ),
                      );

                      _commentController.clear();
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
