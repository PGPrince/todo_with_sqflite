import 'dart:async';
import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:todo_with_sqflite/models/todo_model.dart';

class DatabaseHelper {
  // Singleton instance of DatabaseHelper.
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  // Singleton instance of the actual database connection.
  static Database? _database;

  // Table and column name constants.
  static const String todoTable = 'todo_table';
  static const String colId = 'id';
  static const String colTitle = 'title';
  static const String colDescription = 'description';

  Future<Database> get database async {
    _database ??= await _initializeDatabase();
    return _database!;
  }

  Future<Database> _initializeDatabase() async {
    Directory directory = await getApplicationDocumentsDirectory();

    String path = join(directory.path, 'todo.db');

    return await openDatabase(path, version: 1, onCreate: _createDb);
  }

  Future<void> _createDb(Database db, int newVersion) async {
    await db.execute('''
      CREATE TABLE $todoTable(
        $colId INTEGER PRIMARY KEY AUTOINCREMENT,
        $colTitle TEXT NOT NULL,
        $colDescription TEXT NOT NULL
      )
    ''');
  }

  // Insert a brand-new todo (no id yet). Returns the new row's id.
  Future<int> insertTodo(TodoModel todo) async {
    Database db = await database;
    return await db.insert(todoTable, todo.toMap());
  }

  // Update an existing todo (must already have an id).
  // Returns the number of rows affected (should be 1 on success).
  Future<int> updateTodo(TodoModel todo) async {
    Database db = await database;
    return await db.update(
      todoTable,
      todo.toMap(),
      where: '$colId = ?',
      whereArgs: [todo.id],
    );
  }

  // Delete a todo by id. Returns the number of rows affected.
  Future<int> deleteTodo(int id) async {
    Database db = await database;
    return await db.delete(todoTable, where: '$colId = ?', whereArgs: [id]);
  }

  // Fetch all todos as a typed list of TodoModel.
  Future<List<TodoModel>> getTodoList() async {
    Database db = await database;
    final maps = await db.query(todoTable, orderBy: '$colId DESC');
    return maps.map((map) => TodoModel.fromMap(map)).toList();
  }
}
