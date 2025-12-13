import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'services/auth_service.dart';
import 'pages/feed_page.dart';
import 'pages/profile_page.dart';
import 'pages/teacher_students_page.dart';
import 'pages/teacher_profile_page.dart';

class AppShell extends ConsumerStatefulWidget {
  AppShell({super.key}); // ❌ not const

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);

    final pages = auth.role == "student"
        ? [const FeedPage(), const ProfilePage()]
        : [const TeacherStudentsPage(), const TeacherProfilePage()];

    return Scaffold(
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: auth.role == "student"
            ? const [
          NavigationDestination(
              icon: Icon(Icons.home), label: "Feed"),
          NavigationDestination(
              icon: Icon(Icons.person), label: "Profile"),
        ]
            : const [
          NavigationDestination(
              icon: Icon(Icons.group), label: "Students"),
          NavigationDestination(
              icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
