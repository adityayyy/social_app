import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/posts_service.dart';
import '../pages/post_detail_page.dart';

class PostCard extends ConsumerWidget {
  final Post post;
  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => PostDetailPage(postId: post.id)),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Row(
                children: [
                  CircleAvatar(child: Text(post.author[0])),
                  const SizedBox(width: 8),
                  Text(post.author,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      )),
                ],
              ),

              const SizedBox(height: 10),

              Text(post.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  )),

              if (post.body.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(post.body),
              ],

              if (post.mediaUrls.isNotEmpty) ...[
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    post.mediaUrls.first,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ],

              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_upward),
                        onPressed: () =>
                            ref.read(postsProvider).upvote(post.id),
                      ),
                      Text(post.score.toString()),
                    ],
                  ),
                  Text("${post.comments.length} comments"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
