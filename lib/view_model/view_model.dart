import 'package:flutter/material.dart';

import '../data/post.dart';
import '../data/user.dart';
import '../model/data_repository.dart';

class ViewModel extends ChangeNotifier {
  final dataRepository = DataRepository();

  List<User> users = [];

  List<Post> postsOfSelectedUser = [];

  Future<void> getUsers() async {
    users = await dataRepository.getUsers();
    notifyListeners();
  }

  Future<void> getPostsByUser(int userId) async {
    postsOfSelectedUser = await dataRepository.getPostsByUser(userId: userId);
    notifyListeners();
  }
}
