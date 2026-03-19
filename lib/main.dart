import 'package:flutter/material.dart';
import 'package:test_part3/model/data_repository.dart';
import 'package:test_part3/view/users_page.dart';
import 'package:provider/provider.dart';
import 'package:test_part3/view_model/view_model.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ViewModel(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: UsersPage());
  }
}
