import 'package:flutter_riverpod/flutter_riverpod.dart';

final authProvider =
StateNotifierProvider<AuthService, AuthState>((ref) {
  return AuthService();
});

class AuthState {
  final String username;
  final String? avatarPath;
  final String? bannerPath;

  const AuthState({
    required this.username,
    this.avatarPath,
    this.bannerPath,
  });

  AuthState copyWith({
    String? avatarPath,
    String? bannerPath,
  }) {
    return AuthState(
      username: username,
      avatarPath: avatarPath ?? this.avatarPath,
      bannerPath: bannerPath ?? this.bannerPath,
    );
  }
}

class AuthService extends StateNotifier<AuthState> {
  AuthService()
      : super(
    const AuthState(
      username: "you",
    ),
  );

  void updateAvatar(String path) {
    state = state.copyWith(avatarPath: path);
  }

  void updateBanner(String path) {
    state = state.copyWith(bannerPath: path);
  }
}
