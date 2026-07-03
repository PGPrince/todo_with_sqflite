import 'package:flutter/material.dart';
import 'package:todo_with_sqflite/screens/todo_details.dart';

class TodoLists extends StatefulWidget {
  @override
  State<TodoLists> createState() => TodoListsState();
}

class TodoListsState extends State<TodoLists> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Center(
          child: Text(
            'To Do',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: getTodoListView(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        onPressed: () {
          navigatToDetails('Add To Do');
        },
        tooltip: 'Add Note',
        child: Icon(Icons.add),
      ),
    );
  }

  ListView getTodoListView() {
    return ListView.builder(
      itemCount: count,
      itemBuilder: (context, index) {
        return Card(
          color: Colors.white,
          elevation: 2.0,
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.yellow,
              child: Icon(Icons.keyboard_arrow_right),
            ),
            title: Text('Dummy Title', style: TextStyle(fontSize: 20)),
            subtitle: Text('Dummy Date'),
            trailing: Icon(Icons.delete, color: Colors.red),
            onTap: () {
              navigatToDetails('Edit To Do');
            },
          ),
        );
      },
    );
  }

  void navigatToDetails(String title) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TodoDetails(title)),
    );
  }
}
