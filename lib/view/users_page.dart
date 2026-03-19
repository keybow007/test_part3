import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_part3/view/posts_page.dart';
import 'package:test_part3/view_model/view_model.dart';

import '../data/user.dart';

class UsersPage extends StatelessWidget {
  const UsersPage({super.key});

  @override
  Widget build(BuildContext context) {
    Future(() async {
      getUsers(context);
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Users')),
      //Selector
      body: Selector<ViewModel, List<User>>(
        selector: (context, vm) => vm.users,
        builder: (context, users, child) {
          print("UsersPageのConsumer通った");

          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              return Card(
                child: ListTile(
                  title: Text(user.username),
                  onTap: () => _navigateToPostsPage(context, user),
                ),
              );
            },
          );
        },
      ),
      //Consumer
      // body: Consumer<ViewModel>(
      //   builder: (context, vm, child) {
      //     print("UsersPageのConsumer通った");
      //     final users = vm.users;
      //     return ListView.builder(
      //       itemCount: users.length,
      //       itemBuilder: (context, index) {
      //         final user = users[index];
      //         return Card(
      //           child: ListTile(
      //             title: Text(user.username),
      //             onTap: () => _navigateToPostsPage(context, user),
      //           ),
      //         );
      //       },
      //     );
      //   },
      // ),
    );
  }

  void _navigateToPostsPage(BuildContext context, User selectedUser) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PostsPage(selectedUser: selectedUser)),
    );
    getUsers(context);
  }

  void getUsers(BuildContext context) async {
    final vm = context.read<ViewModel>();
    await vm.getUsers();
  }
}
