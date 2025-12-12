import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final postsProvider =
ChangeNotifierProvider<PostsService>((ref) => PostsService());

class Post {
  final String id;
  final String author;
  final String title;
  final String body;
  final List<String> mediaUrls;
  int score;
  final List<Comment> comments;

  Post({
    required this.id,
    required this.author,
    required this.title,
    required this.body,
    this.mediaUrls = const [],
    this.score = 0,
    List<Comment>? comments,
  }) : comments = comments ?? [];
}

class Comment {
  final String author;
  final String body;

  Comment({required this.author, required this.body});
}

class PostsService extends ChangeNotifier {
  final List<Post> _posts = [];

  List<Post> get posts => _posts;

  /// UI refresh
  void refresh() {
    notifyListeners();
  }

  /// Add new post
  void addPost({
    required String author,
    required String title,
    required String body,
    List<String> mediaUrls = const [],
  }) {
    _posts.insert(
      0,
      Post(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        author: author,
        title: title,
        body: body,
        mediaUrls: mediaUrls,
      ),
    );
    notifyListeners();
  }

  /// Upvote post
  void upvote(String postId) {
    final post = _posts.firstWhere((p) => p.id == postId);
    post.score++;
    notifyListeners();
  }

  /// Add comment
  void addComment(String postId, Comment comment) {
    final post = _posts.firstWhere((p) => p.id == postId);
    post.comments.add(comment);
    notifyListeners();
  }

  /// Profile page
  List<Post> postsByAuthor(String author) {
    return _posts.where((p) => p.author == author).toList();
  }
}
