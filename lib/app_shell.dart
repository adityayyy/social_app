import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'pages/feed_page.dart';
import 'pages/marks_page.dart';
import 'pages/profile_page.dart';

class AppShell extends ConsumerStatefulWidget {
  AppShell({super.key}); // ❌ NOT const

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const FeedPage(),
      const MarksPage(),
      const ProfilePage(),
    ];

    return Scaffold(
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) {
          setState(() => index = i);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: "Feed",
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            label: "Marks",
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
