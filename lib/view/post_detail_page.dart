import 'package:flutter/material.dart';

import '../data/post.dart';

class PostDetailPage extends StatelessWidget {
  final Post post;

  const PostDetailPage({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(post.title)),
      body: Padding(padding: EdgeInsets.all(8.0), child: Text(post.body)),
    );
  }
}
