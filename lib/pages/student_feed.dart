import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class StudentFeed extends StatelessWidget {
  const StudentFeed({super.key});

  @override
  Widget build(BuildContext context) {
    final posts = List.generate(6, (i) => {
      'author': 'User ${i + 1}',
      'content': 'Sample post ${i + 1} — campus fest this Friday at 5pm. Don’t miss it! 🎉',
      'time': '${i + 1}h'
    });

    return Scaffold(
      appBar: AppBar(title: const Text('UniLoop')),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 12),
        itemCount: posts.length,
        itemBuilder: (context, i) {
          final p = posts[i];
          return CardPost(author: p['author']!, content: p['content']!, timeAgo: p['time']!);
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.edit),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Create post coming soon')));
        },
      ),
    );
  }
}
