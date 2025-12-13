import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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

    Widget home;
    if (!auth.hasChosenRole) {
      home = const OnboardingPage();
    } else if (!auth.isLoggedIn) {
      home = LoginPage(); // ❌ NOT const
    } else {
      home = AppShell(); // ❌ NOT const
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UniLoop',
      themeMode: ThemeMode.system,
      theme: ThemeData(
        brightness: Brightness.light,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      home: home,
    );
  }
}
