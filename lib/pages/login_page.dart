import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/auth_service.dart';

class LoginPage extends ConsumerWidget {
  LoginPage({super.key});

  final nameCtrl = TextEditingController();
  final usernameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: "Name"),
            ),

            if (auth.role == "student")
              TextField(
                controller: usernameCtrl,
                decoration: const InputDecoration(labelText: "Username"),
              ),

            if (auth.role == "teacher")
              TextField(
                controller: emailCtrl,
                decoration: const InputDecoration(labelText: "Email"),
              ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                if (auth.role == "student") {
                  ref.read(authProvider.notifier).loginStudent(
                    nameCtrl.text,
                    usernameCtrl.text,
                  );
                } else {
                  ref.read(authProvider.notifier).loginTeacher(
                    nameCtrl.text,
                    emailCtrl.text,
                  );
                }
              },
              child: const Text("Continue"),
            )
          ],
        ),
      ),
    );
  }
}
