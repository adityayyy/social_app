import 'package:flutter/material.dart';

class PostGridItem extends StatelessWidget {
  final String title;
  final String subtitle;
  const PostGridItem({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(8), boxShadow: [
        BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)
      ]),
      child: Center(child: Padding(padding: const EdgeInsets.all(8.0), child: Text(title, style: const TextStyle(fontSize: 12), textAlign: TextAlign.center))),
    );
  }
}
