import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:provider/provider.dart';
import 'package:test_part3/view/post_detail_page.dart';

import '../data/post.dart';
import '../data/user.dart';
import '../view_model/view_model.dart';

class PostsPage extends StatefulWidget {
  final User selectedUser;

  const PostsPage({super.key, required this.selectedUser});

  @override
  State<PostsPage> createState() => _PostsPageState();
}

class _PostsPageState extends State<PostsPage> {
  @override
  void initState() {
    super.initState();
    getPostsByUser(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.selectedUser.username)),
      body: Selector<ViewModel, List<Post>>(
        selector: (context, vm) => vm.postsOfSelectedUser,
        builder: (context, postsOfSelectedUser, child) {
          print("PostsPageのConsumer通った");
          final posts = postsOfSelectedUser;
          return ListView.builder(
            itemCount: posts.length,
            itemBuilder: (context, index) {
              final post = posts[index];
              return Card(
                child: ListTile(
                  title: Text(post.title),
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PostDetailPage(post: post),
                      ),
                    );
                    getPostsByUser(context);
                  },
                ),
              );
            },
          );
        },
      ),
      //Consumer
      // body: Consumer<ViewModel>(
      //   builder: (context, vm, child) {
      //     print("PostsPageのConsumer通った");
      //     final posts = vm.postsOfSelectedUser;
      //     return ListView.builder(
      //       itemCount: posts.length,
      //       itemBuilder: (context, index) {
      //         final post = posts[index];
      //         return Card(
      //           child: ListTile(
      //             title: Text(post.title),
      //             onTap: () async {
      //               await Navigator.push(
      //                 context,
      //                 MaterialPageRoute(
      //                   builder: (context) => PostDetailPage(post: post),
      //                 ),
      //               );
      //               getPostsByUser(context);
      //             },
      //           ),
      //         );
      //       },
      //     );
      //   },
      // ),
    );
  }

  void getPostsByUser(BuildContext context) async {
    final vm = context.read<ViewModel>();
    vm.getPostsByUser(widget.selectedUser.id);
  }
}
