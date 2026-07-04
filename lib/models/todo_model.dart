class TodoModel {
  final int? id;
  final String title;
  final String description;

  TodoModel({this.id, required this.title, required this.description});

  // Builds a TodoModel from a database row (Map).
  factory TodoModel.fromMap(Map<String, dynamic> map) {
    return TodoModel(
      id: map['id'] as int?,
      title: map['title'] as String,
      description: map['description'] as String,
    );
  }

  // Converts this TodoModel into a Map so it can be saved to the database.
  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{'title': title, 'description': description};
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  // Returns a new TodoModel with some fields replaced.
  TodoModel copyWith({int? id, String? title, String? description}) {
    return TodoModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
    );
  }

  @override
  String toString() =>
      'TodoModel(id: $id, title: $title, description: $description)';
}
