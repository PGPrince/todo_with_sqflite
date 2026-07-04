import 'package:flutter/material.dart';
import 'package:todo_with_sqflite/screens/todo_lists.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Todo App',
      theme: ThemeData(colorSchemeSeed: Colors.deepPurple),
      home: const TodoLists(),
    );
  }
}
