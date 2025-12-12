import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'theme.dart';
import 'services/auth_service.dart';
import 'pages/onboarding_page.dart';
import 'pages/login_page.dart';
import 'app_shell.dart';

void main() {
  runApp(const ProviderScope(child: UniLoopApp()));
}

class UniLoopApp extends ConsumerWidget {
  const UniLoopApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);

    return MaterialApp(
      title: 'UniLoop',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: auth.isLoggedIn
          ? AppShell() // ❌ NO const
          : auth.hasChosenRole
          ? const LoginPage()
          : const OnboardingPage(),
    );
  }
}
