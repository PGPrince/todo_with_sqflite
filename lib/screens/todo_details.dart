import 'package:flutter/material.dart';
import 'package:todo_with_sqflite/models/todo_model.dart';
import 'package:todo_with_sqflite/utils/database_helper.dart';

class TodoDetails extends StatefulWidget {
  final String appBarTitle;
  // If null, we're adding a new todo. If not null, we're editing this one.
  final TodoModel? todo;

  const TodoDetails(this.appBarTitle, {this.todo, super.key});

  @override
  State<TodoDetails> createState() => TodoDetailsState();
}

class TodoDetailsState extends State<TodoDetails> {
  final databaseHelper = DatabaseHelper();

  late TextEditingController titleController;
  late TextEditingController descriptionController;

  bool get isEditing => widget.todo != null;

  @override
  void initState() {
    super.initState();
    // Pre-fill the fields if we're editing an existing todo.
    titleController = TextEditingController(text: widget.todo?.title ?? '');
    descriptionController = TextEditingController(
      text: widget.todo?.description ?? '',
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.deepPurple,
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back, color: Colors.white),
          ),
          title: Center(
            child: Text(
              widget.appBarTitle,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.only(top: 15.0, left: 10.0, right: 10.0),
          child: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 15.0, bottom: 15.0),
                child: TextField(
                  controller: titleController,
                  decoration: InputDecoration(
                    hintText: 'Title',
                    labelText: 'Title',
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Colors.deepPurple),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Colors.deepPurple),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 15.0, bottom: 15.0),
                child: TextField(
                  controller: descriptionController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: 'Description',
                    labelText: 'Description',
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Colors.deepPurple),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Colors.deepPurple),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 15.0, bottom: 15.0),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _save,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('Save'),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: ElevatedButton(
                        // Only allow deleting if we're editing an existing todo.
                        onPressed: isEditing ? _delete : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('Delete'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _save() async {
    final title = titleController.text.trim();
    final description = descriptionController.text.trim();

    if (title.isEmpty) {
      _showSnackbar('Title cannot be empty');
      return;
    }

    if (isEditing) {
      // Update: keep the existing id, replace title/description.
      final updatedTodo = widget.todo!.copyWith(
        title: title,
        description: description,
      );
      await databaseHelper.updateTodo(updatedTodo);
    } else {
      // Insert: brand-new todo, no id yet.
      final newTodo = TodoModel(title: title, description: description);
      await databaseHelper.insertTodo(newTodo);
    }

    if (mounted) {
      // Pass 'true' back so the list screen knows to refresh.
      Navigator.pop(context, true);
    }
  }

  void _delete() async {
    if (widget.todo?.id != null) {
      await databaseHelper.deleteTodo(widget.todo!.id!);
    }
    if (mounted) {
      Navigator.pop(context, true);
    }
  }

  void _showSnackbar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}
