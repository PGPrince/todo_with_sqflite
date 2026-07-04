import 'package:flutter/material.dart';
import 'package:todo_with_sqflite/models/todo_model.dart';
import 'package:todo_with_sqflite/utils/database_helper.dart';
import 'package:todo_with_sqflite/screens/todo_details.dart';

class TodoLists extends StatefulWidget {
  const TodoLists({super.key});

  @override
  State<TodoLists> createState() => TodoListsState();
}

class TodoListsState extends State<TodoLists> {
  final databaseHelper = DatabaseHelper();
  List<TodoModel> todoList = [];

  @override
  void initState() {
    super.initState();
    _refreshTodoList();
  }

  Future<void> _refreshTodoList() async {
    final todos = await databaseHelper.getTodoList();
    setState(() {
      todoList = todos;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Center(
          child: Text(
            'To Do',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: todoList.isEmpty
          ? const Center(
              child: Text(
                'No todos yet. Tap + to add one.',
                style: TextStyle(fontSize: 16),
              ),
            )
          : getTodoListView(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        onPressed: () => _navigateToDetails(null, 'Add To Do'),
        tooltip: 'Add Todo',
        child: const Icon(Icons.add),
      ),
    );
  }

  ListView getTodoListView() {
    return ListView.builder(
      itemCount: todoList.length,
      itemBuilder: (context, index) {
        final todo = todoList[index];
        return Card(
          color: Colors.white,
          elevation: 2.0,
          child: ListTile(
            title: Text(todo.title, style: const TextStyle(fontSize: 20)),
            subtitle: Text(todo.description),
            trailing: IconButton(
              onPressed: () => _delete(todo),
              icon: const Icon(Icons.delete, color: Colors.red),
            ),
            onTap: () => _navigateToDetails(todo, 'Edit To Do'),
          ),
        );
      },
    );
  }

  void _delete(TodoModel todo) async {
    if (todo.id == null) return;
    final result = await databaseHelper.deleteTodo(todo.id!);
    if (result != 0) {
      _showSnackbar('Todo deleted successfully');
      _refreshTodoList();
    }
  }

  void _showSnackbar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void _navigateToDetails(TodoModel? todo, String title) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TodoDetails(title, todo: todo)),
    );
    // If the details screen returned true (saved or deleted), refresh.
    if (result == true) {
      _refreshTodoList();
    }
  }
}
