import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/auth_service.dart';

class OnboardingPage extends ConsumerWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Welcome to UniLoop")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Who are you?",
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            FilledButton.icon(
              icon: const Icon(Icons.school),
              label: const Text("I am a Student"),
              onPressed: () => auth.chooseRole("student"),
            ),
            const SizedBox(height: 12),

            FilledButton.icon(
              icon: const Icon(Icons.person_outline),
              label: const Text("I am a Teacher"),
              onPressed: () => auth.chooseRole("teacher"),
            ),
          ],
        ),
      ),
    );
  }
}
