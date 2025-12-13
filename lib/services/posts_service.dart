import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// PROVIDER (single source of truth)
final postsProvider =
ChangeNotifierProvider<PostsService>((ref) => PostsService());

/// MODELS
class Post {
  final String id;
  final String author;
  final String title;
  final String body;
  final List<String> mediaUrls;

  int score;
  bool isUpvoted;
  final List<Comment> comments;

  Post({
    required this.id,
    required this.author,
    required this.title,
    required this.body,
    this.mediaUrls = const [],
    this.score = 0,
    this.isUpvoted = false,
    List<Comment>? comments,
  }) : comments = comments ?? [];
}

class Comment {
  final String author;
  final String body;

  Comment({
    required this.author,
    required this.body,
  });
}

/// SERVICE
class PostsService extends ChangeNotifier {
  final List<Post> _posts = [];

  List<Post> get posts => _posts;

  void refresh() {
    notifyListeners();
  }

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

  /// ✅ Reddit-style toggle upvote
  void toggleUpvote(String postId) {
    final post = _posts.firstWhere((p) => p.id == postId);

    if (post.isUpvoted) {
      post.score--;
      post.isUpvoted = false;
    } else {
      post.score++;
      post.isUpvoted = true;
    }
    notifyListeners();
  }

  void addComment(String postId, Comment comment) {
    final post = _posts.firstWhere((p) => p.id == postId);
    post.comments.add(comment);
    notifyListeners();
  }

  List<Post> postsByAuthor(String author) {
    return _posts.where((p) => p.author == author).toList();
  }
}
