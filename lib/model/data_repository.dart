import 'dart:convert';

import 'package:test_part3/data/post.dart';
import 'package:http/http.dart' as http;
import 'package:test_part3/data/user.dart';

//TODO [注] このファイルは編集不可！！

class DataRepository {
  final String BASE_URL = "https://jsonplaceholder.typicode.com";

  //なぜかFlutterからJsonPlaceHolderにアクセスしたら403ForbiddenになるのでGrokに聞いてみた
  final headers = {
    'User-Agent':
        'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
    'Accept': 'application/json',
  };

  Future<List<User>> getUsers() async {
    final requestUrl = Uri.parse('$BASE_URL/users');
    final response = await http.get(requestUrl, headers: headers);
    if (response.statusCode == 200) {
      //responseBodyはMap
      final responseBody = json.decode(response.body) as List<dynamic>;
      return responseBody.map((item) => User.fromMap(item)).toList();
    } else {
      print("${response.reasonPhrase}");
      throw Exception('Failed to load users');
    }
  }

  Future<List<Post>> getPostsByUser({required int userId}) async {
    final response = await http.get(
      Uri.parse('$BASE_URL/posts'),
      headers: headers,
    );
    if (response.statusCode == 200) {
      //URLでuserIdでフィルタをかけるとなぜかエラーになるので、一旦全部取得してメモリ上で絞り込むことにした
      final responseBody = json.decode(response.body) as List<dynamic>;
      final allPosts = responseBody.map((item) => Post.fromMap(item)).toList();
      return allPosts.where((post) => post.userId == userId).toList();
    } else {
      throw Exception('Failed to load posts');
    }
  }
}
