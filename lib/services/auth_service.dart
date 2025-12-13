import 'package:flutter_riverpod/flutter_riverpod.dart';

final authProvider =
StateNotifierProvider<AuthService, AuthState>((ref) {
  return AuthService();
});

class AuthState {
  final bool isLoggedIn;
  final bool hasChosenRole;
  final String role; // student | teacher

  final String name;
  final String username; // student only
  final String email; // teacher only
  final String bio;

  final String? avatarPath;
  final String? bannerPath;

  const AuthState({
    required this.isLoggedIn,
    required this.hasChosenRole,
    required this.role,
    required this.name,
    required this.username,
    required this.email,
    required this.bio,
    this.avatarPath,
    this.bannerPath,
  });

  factory AuthState.initial() => const AuthState(
    isLoggedIn: false,
    hasChosenRole: false,
    role: '',
    name: '',
    username: '',
    email: '',
    bio: '',
  );

  AuthState copyWith({
    bool? isLoggedIn,
    bool? hasChosenRole,
    String? role,
    String? name,
    String? username,
    String? email,
    String? bio,
    String? avatarPath,
    String? bannerPath,
  }) {
    return AuthState(
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      hasChosenRole: hasChosenRole ?? this.hasChosenRole,
      role: role ?? this.role,
      name: name ?? this.name,
      username: username ?? this.username,
      email: email ?? this.email,
      bio: bio ?? this.bio,
      avatarPath: avatarPath ?? this.avatarPath,
      bannerPath: bannerPath ?? this.bannerPath,
    );
  }
}

class AuthService extends StateNotifier<AuthState> {
  AuthService() : super(AuthState.initial());

  void chooseRole(String role) {
    state = state.copyWith(role: role, hasChosenRole: true);
  }

  void loginStudent(String name, String username) {
    state = state.copyWith(
      isLoggedIn: true,
      name: name,
      username: username,
      email: '',
    );
  }

  void loginTeacher(String name, String email) {
    state = state.copyWith(
      isLoggedIn: true,
      name: name,
      email: email,
      username: '',
    );
  }

  void updateProfile(String name, String bio) {
    state = state.copyWith(name: name, bio: bio);
  }

  void updateAvatar(String path) {
    state = state.copyWith(avatarPath: path);
  }

  void updateBanner(String path) {
    state = state.copyWith(bannerPath: path);
  }
}
