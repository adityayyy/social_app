import 'package:flutter/material.dart';

class MediaViewer extends StatelessWidget {
  final List<String> urls;

  const MediaViewer({super.key, required this.urls});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: PageView.builder(
        itemCount: urls.length,
        itemBuilder: (context, index) {
          return InteractiveViewer(
            child: Image.network(
              urls[index],
              fit: BoxFit.contain,
              width: double.infinity,
            ),
          );
        },
      ),
    );
  }
}
